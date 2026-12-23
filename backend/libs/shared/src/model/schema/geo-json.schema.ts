import { Prop, Schema } from '@nestjs/mongoose';
import { GeoJsonType } from '../enum/geo-json-type.enum';
import { IsArray, IsNotEmpty, IsOptional } from 'class-validator';

@Schema({ _id: false })
export class GeoJsonPoint {


    @IsOptional()
    @Prop({
        type: String,
        required: true,
        enum: [GeoJsonType.point],
        default: GeoJsonType.point
    })
    type: string;

    @IsNotEmpty()
    @IsArray()
    @Prop({
        type: [Number],
        required: true,
        validate: {
            validator: function (coordinates: number[]) {
                // Check array length
                if (coordinates.length !== 2) return false;

                // Check coordinate ranges
                const [longitude, latitude] = coordinates;
                return longitude >= -180 && longitude <= 180 &&
                    latitude >= -90 && latitude <= 90;
            },
            message: 'Coordinates must be an array of 2 numbers with longitude between -180 and 180, and latitude between -90 and 90'
        }
    })
    coordinates: number[];

    @IsOptional()
    @Prop()
    address: string;
}


@Schema({ _id: false })
export class GeoJsonLineString {
    @Prop({
        type: String,
        required: true,
        enum: [GeoJsonType.line],
        default: GeoJsonType.line
    })
    type: string;

    @Prop({
        type: [[Number]],
        required: true,
        validate: {
            validator: function (coordinates: number[][]) {
                // Check minimum points
                if (coordinates.length < 2) return false;

                // Check each point
                return coordinates.every(point => {
                    if (point.length !== 2) return false;
                    const [longitude, latitude] = point;
                    return longitude >= -180 && longitude <= 180 &&
                        latitude >= -90 && latitude <= 90;
                });
            },
            message: 'LineString must have at least 2 points, each point must be [longitude, latitude] with valid ranges'
        }
    })
    coordinates: number[][];

    @Prop()
    address: string;
}


@Schema({ _id: false })
export class GeoJsonPolygon {
    @Prop({
        type: String,
        required: true,
        enum: [GeoJsonType.polygon],
        default: GeoJsonType.polygon
    })
    type: string;

    @Prop({
        type: [[[Number]]],
        required: true,
        validate: {
            validator: function (coordinates: number[][][]) {
                // Check if coordinates array is empty
                if (coordinates.length === 0) return false;

                // Validate each ring
                return coordinates.every((ring, ringIndex) => {
                    // Each ring must have at least 4 points
                    if (ring.length < 4) return false;

                    // Each point must be valid coordinates
                    const validCoordinates = ring.every(point => {
                        if (point.length !== 2) return false;
                        const [longitude, latitude] = point;
                        return longitude >= -180 && longitude <= 180 &&
                            latitude >= -90 && latitude <= 90;
                    });
                    if (!validCoordinates) return false;

                    // First and last points must be identical
                    if (ring[0][0] !== ring[ring.length - 1][0] ||
                        ring[0][1] !== ring[ring.length - 1][1]) {
                        return false;
                    }

                    // If this is an inner ring (hole), check if it's inside the outer ring
                    if (ringIndex > 0) {
                        return isRingInsideOuter(ring, coordinates[0]);
                    }

                    return true;
                });
            },
            message: 'Invalid polygon: Each ring must have at least 4 points, first and last points must be identical, ' +
                'coordinates must be valid [longitude, latitude], and inner rings must be inside the outer ring'
        }
    })
    coordinates: number[][][];

    @Prop()
    address: string;
}


// Helper function to check if a point is inside a polygon
function isPointInPolygon(point: number[], polygon: number[][]): boolean {
    let inside = false;
    for (let i = 0, j = polygon.length - 1; i < polygon.length; j = i++) {
        const xi = polygon[i][0], yi = polygon[i][1];
        const xj = polygon[j][0], yj = polygon[j][1];

        const intersect = ((yi > point[1]) !== (yj > point[1]))
            && (point[0] < (xj - xi) * (point[1] - yi) / (yj - yi) + xi);
        if (intersect) inside = !inside;
    }
    return inside;
}

// Helper function to check if a ring is inside another ring
function isRingInsideOuter(inner: number[][], outer: number[][]): boolean {
    // Check if at least one point of the inner ring is inside the outer ring
    return inner.some(point => isPointInPolygon(point, outer));
}