@echo off
echo 阿里云OSS文件上传脚本
echo ========================

echo 请确保已安装ossutil工具
echo 下载地址：https://help.aliyun.com/document_detail/120075.html

echo.
echo 配置ossutil（首次运行需要）：
echo ossutil config
echo   Endpoint: oss-cn-hangzhou.aliyuncs.com
echo   AccessKeyId: 您的AccessKey ID
echo   AccessKeySecret: 您的AccessKey Secret
echo.

echo 批量上传命令：
echo.

echo 1. 上传主页文件：
echo ossutil cp "index copy.html" oss://azlg-website/index.html

echo.
echo 2. 上传产品详情页：
echo ossutil cp "az-ring-detail.html" oss://azlg-website/

echo.
echo 3. 上传售后页面：
echo ossutil cp "after-sales.html" oss://azlg-website/

echo.
echo 4. 上传博客目录：
echo ossutil cp blog/ oss://azlg-website/blog/ -r

echo.
echo 5. 上传图片资源（重新组织结构）：
echo ossutil cp "产品资料与图片/轮播图/" oss://azlg-website/images/carousel/ -r
echo ossutil cp "产品资料与图片/首页与商品详情/" oss://azlg-website/images/products/ -r
echo ossutil cp "产品资料与图片/logo.png" oss://azlg-website/images/
echo ossutil cp "产品资料与图片/小程序二维码.jpg" oss://azlg-website/images/qrcodes/
echo ossutil cp "产品资料与图片/下载.png" oss://azlg-website/images/qrcodes/
echo ossutil cp "产品资料与图片/jd二维码.png" oss://azlg-website/images/qrcodes/

echo.
echo 6. 上传字体文件：
echo ossutil cp "fonts/Inter Web/Inter.var.woff2" oss://azlg-website/fonts/

echo.
echo 7. 设置文件权限为公共读：
echo ossutil set-acl oss://azlg-website/ public-read -r

echo.
echo 完成后访问：http://azlg-website.oss-cn-hangzhou.aliyuncs.com
pause
