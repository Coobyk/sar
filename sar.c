#include <stdio.h>
#include <stdlib.h>
#include <string.h>

struct task {
  char name[64];
  char cmd[512];
};

int main(int argc, char *argv[]) {
  FILE *f = fopen("sarc", "r");
  if (!f) {
    printf("no sarc file found\n");
    return 1;
  }

  struct task tasks[64] = {0};
  int count = 0;
  char line[256];

  while (fgets(line, sizeof(line), f) && count < 64) {
    line[strcspn(line, "\r\n")] = '\0';
    if (!line[0] || line[0] == '#') continue;

    if ((line[0] == '\t' || line[0] == ' ') && count > 0) {
      strcat(tasks[count-1].cmd, line + 1);
      strcat(tasks[count-1].cmd, "\n");
    } else {
      char *colon = strchr(line, ':');
      if (!colon) continue;
      *colon = '\0';
      strcpy(tasks[count].name, line);
      if (*(colon + 1)) {
	strcat(tasks[count].cmd, colon + 1);
	strcat(tasks[count].cmd, "\n");
      }
      count++;
    }
  }
  
  fclose(f);

  if (argc < 2) {
    for (int i = 0; i < count; i++) printf("• %s\n", tasks[i].name);
    return 0;
  }

  for (int i = 0; i < count; i++) {
    if (strcmp(argv[1], tasks[i].name) == 0) {
      return system(tasks[i].cmd);
    }
  }

  printf("no such task found\n");
  return 1;
}
