
#' 处理逻辑
#'
#' @param input 输入
#' @param output 输出
#' @param session 会话
#' @param dms_token 口令
#'
#' @return 返回值
#' @export
#'
#' @examples
#' ForeignReceViewServer()
ForeignReceViewServer <- function(input,output,session,dms_token,erp_token) {
  #获取参数


  shiny::observeEvent(input$btn_ForeignRece_view,{

    data = mdlJhForeignRecePkg::ForeignRece_view(erp_token = erp_token)

    tsui::run_dataTable2(id ='ForeignRece_resultView' ,data = data)

    tsui::run_download_xlsx(id = 'dl_ForeignRece',data =data ,filename ='待收款查询数据.xlsx' )






  })



}


#' 处理逻辑
#'
#' @param input 输入
#' @param output 输出
#' @param session 会话
#' @param dms_token 口令
#'
#' @return 返回值
#' @export
#'
#' @examples
#' ForeignReceUpdateServer()
ForeignReceUpdateServer <- function(input,output,session,dms_token,erp_token) {
  #获取参数
  text_ForeignRece = tsui::var_file('text_ForeignRece')

  shiny::observeEvent(input$btn_ForeignRece_update,{

    filename=text_ForeignRece()

    if(filename==''  || is.null(filename)){

      tsui::pop_notice("请先上传文件")


    }else{

      data <- readxl::read_excel(filename,col_types = c("text","text","text","text","text","text","text","numeric",
                                                        "text","text","text","text","text","text","numeric","numeric","text","text"
                                                        ))

      data = as.data.frame(data)
      data = tsdo::na_standard(data)

      tsda::db_writeTable2(token = erp_token,table_name = 'rds_cas_src_t_md_accountDetail_FRTask_upload_input',r_object = data,append = TRUE)


      mdlJhForeignRecePkg::ForeignRece_update(erp_token = erp_token)

      tsui::pop_notice("更新成功")


    }


  })



}


#' 处理逻辑
#'
#' @param input 输入
#' @param output 输出
#' @param session 会话
#' @param dms_token 口令
#'
#' @return 返回值
#' @export
#'
#' @examples
#' ForeignReceServer()
ForeignReceServer <- function(input,output,session,dms_token,erp_token) {
  ForeignReceViewServer(input = input,output = output,session = session,dms_token = dms_token,erp_token=erp_token)

  ForeignReceUpdateServer(input = input,output = output,session = session,dms_token = dms_token,erp_token=erp_token)


}
