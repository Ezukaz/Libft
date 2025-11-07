# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: katakaha <katakaha@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/10/25 19:21:57 by katakaha          #+#    #+#              #
#    Updated: 2025/10/29 19:18:28 by katakaha         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME = libft.a
CC = cc
AR = ar rcs
RM = rm -f
CFLAGS = -Wall -Wextra -Werror

SRC = $(addsuffix .c, \
ft_atoi \
ft_bzero \
ft_calloc \
ft_isalnum \
ft_isalpha \
ft_isascii \
ft_isdigit \
ft_isprint \
ft_memchr \
ft_memcmp \
ft_memcpy \
ft_memmove \
ft_memset \
ft_strchr \
ft_strdup \
ft_strlcat \
ft_strlcpy \
ft_strlen \
ft_strncmp \
ft_strnstr \
ft_strrchr \
ft_tolower \
ft_toupper \
ft_substr \
ft_strjoin \
ft_strtrim \
ft_split \
ft_itoa \
ft_strmapi \
ft_striteri \
ft_putchar_fd \
ft_putstr_fd \
ft_putendl_fd \
ft_putnbr_fd)

BONUS_SRC = $(addsuffix _bonus.c, \
ft_lstnew \
ft_lstadd_front \
ft_lstsize \
ft_lstlast \
ft_lstadd_back \
ft_lstdelone \
ft_lstclear \
ft_lstiter \
ft_lstmap)

OBJ = $(SRC:.c=.o)
BONUS_OBJ = $(BONUS_SRC:.c=.o)

all: $(NAME)

$(NAME): $(OBJ)
	$(AR) $@ $^

bonus: $(NAME) $(BONUS_OBJ)
	$(AR) $(NAME) $(BONUS_OBJ)

# ----------- OBJECTS -------------
# Mandatory objects only
$(OBJ): %.o: %.c
	$(CC) $(CFLAGS) -MMD -c $< -o $@

# Bonus objects only when BONUS_OBJ populated
$(BONUS_OBJ): %.o: %.c
	$(CC) $(CFLAGS) -MMD -c $< -o $@

# ---------- DEPENDENCIES ----------
DEP = $(OBJ:.o=.d)
BONUS_DEP = $(BONUS_OBJ:.o=.d)

-include $(DEP) $(BONUS_DEP)

# ---------- CLEAN RULES -----------
clean:
	$(RM) $(OBJ) $(BONUS_OBJ) $(DEP) $(BONUS_DEP)

fclean: clean
	$(RM) $(NAME) $(wildcard test_*)

re: fclean all

# -------------- TEST ---------------
TEST ?=
TEST_SRC = ft_$(TEST).c
TEST_BIN = test_$(TEST)
TEST_MACRO = TEST

test: $(NAME)
	$(CC) $(CFLAGS) -g -fsanitize=address -lbsd -I. -D$(TEST_MACRO) \
		$(TEST_SRC) $(NAME) -o $(TEST_BIN)

run: test
	./$(TEST_BIN) | cat -e

.PHONY: all clean fclean re test bonus
