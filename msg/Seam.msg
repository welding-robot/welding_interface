string id
geometry_msgs/Point[] points
geometry_msgs/Vector3[] tangents
# Surface A outward normals, one per point. Fillet offsets use both normals.
geometry_msgs/Vector3[] reference_normals
# Surface B outward normals, one per point for fillets, empty for a single surface.
geometry_msgs/Vector3[] secondary_normals
bool closed
