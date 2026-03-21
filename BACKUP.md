# Backup Strategy

This is a brief guide to backing up your NixOS configuration and user data.

## /etc/nixos Configuration

Your NixOS configuration should be stored in a private Git repository.

### Using git-crypt for Secrets
To manage secrets like passwords or API tokens within your Git repository, you can use `git-crypt`.

1.  **Initialize `git-crypt`** in your repository:
    ```bash
    git-crypt init
    ```

2.  **Create a `.gitattributes` file** to specify which files to encrypt. For example:
    ```
    secrets.nix filter=git-crypt diff=git-crypt
    *.key filter=git-crypt diff=git-crypt
    ```

3.  **Add users** who can access the secrets:
    ```bash
    git-crypt add-gpg-user your_gpg_user_id
    ```

## User Home Directories

For user data, consider automated backup solutions like:

*   **BorgBackup (with Borgmatic)**: A powerful, deduplicating backup program.
*   **Restic**: A fast, secure, and efficient backup program.
*   **Syncthing**: For continuous file synchronization across multiple devices.
