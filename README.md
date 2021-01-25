# Code Structure
* /database/ACCOUNT/          This is for account-level Snowflake changes such as adding users, roles, integrations, etc.
* /database/OBJECTS/          This is for creating objects within a database.
* /deployment/                Code for deployment.  You can likely ignore.
* /utilities/                 Misc. utilities that help with building.  You can likely deployment
* /acct-deploy-manifest.txt   List of ACCOUNT changes you want to deploy
* /db-deploy-manifest.txt     List of OBJECTS changes you want to deploy

# Process
1. Create a branch related to your feature / user story
2. Do you development in that branch
3. Save changes in /database/OBJECTS/ or /database/ACCOUNT/ as appropriate
4. Update appropriate manifest files
5. Run pipeline against DEV (optional) if you didn't build the code there manually.
6. Run pipeline against UAT-PRD.  Once code is accepted in UAT we will allow the PRD process to complete.
7. Create Pull request to merge code back into master branch.
