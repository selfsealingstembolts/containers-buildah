FROM quay.io/buildah/stable:v1.42.2-immutable@sha256:8288ef6573fe6e7ad37fa21479b84ea3e4945613604292b1a3eb813ab9856dff

RUN sed -i -e 's|^mount_program = .*|#mount_program|' /etc/containers/storage.conf && \
    sed -i -e 's|^mountopt = .*$|mountopt = "nodev"|' /etc/containers/storage.conf
