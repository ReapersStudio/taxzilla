
export enum DocumentType {
    file = 'file',
    folder = 'folder',
    ref = 'ref'
}

export enum FileType {
    pdf = 'pdf',
    doc = 'doc',
    docx = 'docx',
    txt = 'txt',
    jpg = 'jpg',
    jpeg = 'jpeg',
    png = 'png',
    webp = 'webp',
    mp4 = 'mp4',
    mp3 = 'mp3',
    json = 'json',
    xml = 'xml',
    yml = 'yml',
    yaml = 'yaml',
    ppt = 'ppt',
    pptx = 'pptx',
    csv = 'csv',
    xls = 'xls',
    xlsx = 'xlsx',
    odt = 'odt',
    ods = 'ods',
    odp = 'odp',
    zip = 'zip',
    rar = 'rar',
    unknown = 'unknown'
}

export enum DocumentSecurity {
    public = 'public',
    private = 'private',
    protected = 'protected',
}


export enum DocOfEntity {
    enquiries = 'enquiries',
    jobs = 'jobs',
    optionsDocTypes = 'options.docTypes',
    requiredDocsSpecimen = 'requiredDocs.specimen',
    tasks = 'tasks'
}


export enum DefaultFolder {
    enquiries = 'Enquiries',
    id = 'ID',
    jobs = 'Jobs',
    tasks = 'Tasks',
    specimens = 'Specimens',
}
