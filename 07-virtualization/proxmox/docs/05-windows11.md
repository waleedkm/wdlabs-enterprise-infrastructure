# Windows 11 deployment
VM 102 (WIN11) was created with 2 cores, 4 GiB RAM, OVMF, pre-enrolled Secure Boot keys, TPM 2.0, VirtIO SCSI and vmbr0. Firmware and swtpm packages were confirmed installed. The initial disk was 50 GiB and OS type Linux; recommended corrections below were supplied before the user reported lab completion.

For a fresh installation only, stop the VM gracefully and verify it is stopped. Do not change machine type or CPU blindly on an existing installed guest.
```sh
qm set 102 --ostype win11 --machine q35 --cpu host
qm resize 102 scsi0 64G
qm set 102 --ide0 local:iso/virtio-win.iso,media=cdrom
qm set 102 --boot 'order=ide2;scsi0'
qm set 102 --agent enabled=1
```
Use an official Windows 11 ISO and VirtIO driver ISO. During setup load `vioscsi\w11\amd64` for storage and `NetKVM\w11\amd64` for networking. Install VirtIO guest tools after setup. Switch boot order to the system disk after installation. Validate in Windows using `msinfo32`, `tpm.msc`, and PowerShell `Get-Tpm`, `Confirm-SecureBootUEFI`, `Test-NetConnection 192.168.200.12 -Port 80`. Final Windows guest outputs and corrected VM configuration were not supplied; these are recommended validation steps, not captured results.
