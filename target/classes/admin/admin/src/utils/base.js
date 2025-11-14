const base = {
    get() {
        return {
            url : "http://localhost:8080/EHRMS/",
            name: "EHRMS",
            // 退出到首页链接
            indexUrl: ''
        };
    },
    getProjectName(){
        return {
            projectName: "企业人事管理系统"
        } 
    }
}
export default base
