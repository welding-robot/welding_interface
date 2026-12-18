# welding_interface

纯 ROS 接口 package，包含 OperationStatus、Seam、SeamResult 消息和 StartScan、CaptureFrame、FinishScan、DetectSeam、GetWorkpieceScene 服务，以及 ExecuteWelding Action。

所有几何长度采用米；Seam.points/tangents 使用 SeamResult.header.frame_id 指定的坐标系。切向可为空，否则应与点列等长。cloud_revision=0 保留为没有有效融合点云；非 OK 响应的结果字段不可作为有效结果使用。

CaptureFrame.sample_id 在当前会话中作为幂等键；frame_id 是采样记录 ID，header.frame_id 才是相机坐标系。fusion_status 与采集 status 分离。

GetWorkpieceScene 只返回成功配准且 session_id、cloud_revision 匹配的工件位姿、配准质量和点云快照。点云 header 与焊缝结果共用坐标系、时间戳及采集 revision。该接口新增后，应重编译接口、视觉服务端和任务节点。

服务调用流程和阶段限制见 ../vision_guide_pkg/README.md。
