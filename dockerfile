# 1. Start with the official Microsoft base image
FROM mcr.microsoft.com/mssql/server:2022-latest

# 2. Add metadata (Professional best practice for team environments)
LABEL maintainer="john111723"
LABEL version="1.0"
LABEL description="Custom Enterprise SQL Server 2022 Image"

# 3. Temporarily switch to the 'root' admin user to copy files and set permissions
USER root

# 4. Create a custom directory for database backups
RUN mkdir -p /var/opt/mssql/backup

# 5. Copy your custom configuration file into the container
COPY mssql.conf /var/opt/mssql/mssql.conf

# 6. Change ownership of these files to the secure 'mssql' user
RUN chown -R mssql:root /var/opt/mssql/backup && \
    chown mssql:root /var/opt/mssql/mssql.conf

# 7. Switch BACK to the restricted 'mssql' user for security!
# (Running databases as 'root' is a massive security risk)
USER mssql

# 8. Expose the default SQL port
EXPOSE 1433