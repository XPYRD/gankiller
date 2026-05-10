function getDeployBasePath() {
    if (process.env.NODE_ENV === 'development') {
        return '/ssml1ro4'
    }

    const path = window.location.pathname
    if (path.indexOf('/ssml1ro4/') === 0 || path.indexOf('/ssml1ro4') === 0) {
        return '/ssml1ro4'
    }

    return ''
}

function getOrigin() {
    return window.location.protocol + '//' + window.location.host
}

const base = {
    get() {
        const basePath = getDeployBasePath()
        const origin = getOrigin()
        return {
            url: basePath ? `${origin}${basePath}/` : `${origin}/`,
            name: "ssml1ro4",
            // 退出到首页链接
            indexUrl: basePath ? `${origin}${basePath}/front/index.html` : `${origin}/front/index.html`
        };
    },
    getProjectName(){
        return {
            projectName: "社区文化娱乐管理系统"
        } 
    }
}
export default base
