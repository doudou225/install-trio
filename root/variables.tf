variable "profile" {
  type = string
}

variable "region" {
  type = string
}

variable "path_sophos_windows" {
  type = string

  validation {
    condition = can(regex(".exe$", var.path_sophos_windows))
    error_message = "Please reference a .exe file!"
  }
}

variable "path_sophos_linux" {
  type = string

  validation {
    condition = can(regex(".sh$", var.path_sophos_linux))
    error_message = "Please reference a .sh file!"
  }
}

variable "path_r7_windows" {
  type = string

  validation {
    condition = can(regex(".msi$", var.path_r7_windows))
    error_message = "Please reference a .msi file!"
  }
}

variable "path_r7_deb_linux_x64" {
  type = string

  validation {
    condition = can(regex(".deb$", var.path_r7_deb_linux_x64))
    error_message = "Please reference a .deb file!"
  }
}

variable "path_r7_deb_linux_x64_arm64" {
  type = string

  validation {
    condition = can(regex(".deb$", var.path_r7_deb_linux_x64_arm64))
    error_message = "Please reference a .deb file!"
  }
}

variable "path_r7_rpm_linux_x64" {
  type = string

  validation {
    condition = can(regex(".rpm$", var.path_r7_rpm_linux_x64))
    error_message = "Please reference a .rpm file!"
  }
}

variable "path_r7_rpm_linux_x64_aarch64" {
  type = string

  validation {
    condition = can(regex(".rpm$", var.path_r7_rpm_linux_x64_aarch64))
    error_message = "Please reference a .rpm file!"
  }
}

variable "r7_linux_version" {
  type = string
  
  validation {
    condition = can(regex("^[0-9]+(\\.[0-9]+)*$", var.r7_linux_version))
    error_message = "Rapid7 version consists only of digits and dots!"
  }
}

variable "path_pmp_windows" {
  type = string

  validation {
    condition = can(regex(".zip$", var.path_pmp_windows))
    error_message = "Please reference a .zip file!"
  }
}

variable "path_pmp_linux" {
  type = string

  validation {
    condition = can(regex(".zip$", var.path_pmp_linux))
    error_message = "Please reference a .zip file!"
  }
}
