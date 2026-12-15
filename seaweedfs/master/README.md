Role Name
=========

Configures a SeaweedFS master node.

Two deployment modes are supported, selected with `seaweedfs_mode`:

- `systemd` (default): runs the master as a podman/quadlet container
  (`/etc/containers/systemd/<container_name>.container`) managed by systemd.
- `openrc`: runs the master as a bare `weed` binary (already installed on the
  host) managed by openrc. The role installs the base init script
  `/etc/init.d/seaweedfs`, creates a per-instance symlink
  `/etc/init.d/<service_name>` pointing to it, and writes the daemon arguments
  to `/etc/conf.d/<service_name>`. The service is added to the `default`
  runlevel and started/restarted as needed.

Requirements
------------

- systemd mode: podman with quadlet support.
- openrc mode: seaweedfs (`weed` binary) installed on the host, `seaweedfs`
  user/group present, openrc (`rc-update`, `rc-service`) available.

Role Variables
--------------

- `seaweedfs_mode` (default: `systemd`): deployment mode, `systemd` or `openrc`.
- `seaweedfs_master_enabled` (default: `true`): enable/disable the daemon.
  systemd mode: `enabled` state of the quadlet unit. openrc mode: creates
  (or removes) the `/etc/runlevels/default/<service_name>` symlink and
  starts/stops the daemon accordingly.
- `seaweedfs_master_toml_enabled` (default: `true`): manage
  `/etc/seaweedfs/master.toml`.
- `seaweedfs_master_list`: list of master objects. Per object:
  - `ip`, `ip_bind`, `port`, `port_grpc`, `peers`, `mdir`,
    `defaultReplication`, `volumeSizeLimitMB`
  - `container_name` (systemd mode): container/service name.
  - `openrc_service_name` (openrc mode, default: `seaweedfs.master-1`):
    openrc service name, e.g. `seaweedfs.master-1` creates
    `/etc/init.d/seaweedfs.master-1` and `/etc/conf.d/seaweedfs.master-1`.
- `seaweedfs_security_enabled` (from the `security` role): when `true`,
  `-disableHttp` is added to the daemon arguments.

Dependencies
------------

None.

Example Playbook
----------------

systemd mode (default):

    - hosts: seaweedfs_master
      roles:
        - role: seaweedfs/master

openrc mode:

    - hosts: seaweedfs_master
      vars:
        seaweedfs_mode: openrc
      roles:
        - role: seaweedfs/master

License
-------

MIT-0

Author Information
------------------

Ewa Prycka (acmelab.top)
