# welding_interface

纯 ROS 接口 package，包含 OperationStatus、Seam、SeamResult 三个消息和 StartScan、CaptureFrame、FinishScan、DetectSeam 四个服务。

所有几何长度采用米；Seam.points/tangents 使用 SeamResult.header.frame_id 指定的坐标系。切向可为空，否则应与点列等长。cloud_revision=0 保留为没有有效融合点云；非 OK 响应的结果字段不可作为有效结果使用。

CaptureFrame.sample_id 在当前会话中作为幂等键；frame_id 是采样记录 ID，header.frame_id 才是相机坐标系。fusion_status 与采集 status 分离。

服务调用流程和阶段限制见 ../vision_guide_pkg/README.md。
