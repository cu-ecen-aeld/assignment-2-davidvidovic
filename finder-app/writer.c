#include <stdio.h>
#include <syslog.h>

int main(int argc, char *argv[])
{
	openlog(NULL, LOG_CONS, LOG_USER);
	if(argc != 3)
	{
		syslog(LOG_ERR , "Invalid number of args\r\n");
		return 1;
	}

	char* file_path = argv[1];

	FILE *fptr = fopen(file_path, "w");
	if(fptr == NULL)
	{
		syslog(LOG_ERR, "Could not create a file\r\n");
		return 1;
	}
	syslog(LOG_DEBUG, "Writing %s to %s", argv[2], argv[1]);
	fprintf(fptr, "%s", argv[2]);
	fclose(fptr);

	closelog();
	
	return 0;
}
