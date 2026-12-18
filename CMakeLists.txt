cmake_minimum_required(VERSION 3.8)
project(welding_interface)
find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(std_msgs REQUIRED)
find_package(sensor_msgs REQUIRED)
find_package(action_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)
rosidl_generate_interfaces(${PROJECT_NAME}
  "action/ExecuteWelding.action"
  "msg/OperationStatus.msg"
  "msg/Seam.msg"
  "msg/SeamResult.msg"
  "srv/StartScan.srv"
  "srv/CaptureFrame.srv"
  "srv/FinishScan.srv"
  "srv/DetectSeam.srv"
  "srv/GetWorkpieceScene.srv"
  DEPENDENCIES sensor_msgs std_msgs geometry_msgs action_msgs)
ament_export_dependencies(rosidl_default_runtime)
ament_package()
