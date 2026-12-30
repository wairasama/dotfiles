# =====================================================
# Virtual Machine Management
# =====================================================

if command -v virsh >/dev/null 2>&1; then

    # Kali Linux

    kali-start() {
        virsh -c qemu:///system start kali
    }

    kali-stop() {
        virsh -c qemu:///system shutdown kali
    }

    kali-status() {
        virsh -c qemu:///system domstate kali
    }

    kali-info() {
        virsh -c qemu:///system dominfo kali
    }

    kali-ip() {
        virsh -c qemu:///system domifaddr kali --source agent
    }

    kali-gui() {
        virt-manager --connect qemu:///system \
            --show-domain-console kali
    }

    kali() {
        ssh kali
    }

fi
