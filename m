Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483227;
	b=ujLXUegSfRLaaCKetoX24+yr4TtPk5yeA8Jt/MDJ+ocY/t+4INVLO1k258EZDn3hBu3b
	 KTbRp4jn9t89gKwGGMpgum9Z/8Wo+f35H9O1tXN4tMwLdlqV1S/I2A3srWHp5M7Z2m05F
	 er53bYlm7l8+xUiEF3Nj0k/j7cK3aJvpO+q8Hki1D5znB+ExJ++y2l+XJ8cmaEudQINv5
	 EKQ9vW6I0HGV9KElobiPD+uBCALG4pEk9tpwnNWYSvCvjUL1y1+lho7fgkz+AfJuSkNxf
	 coTGwcelep4MPSK8gX3+5FkDGZUbeWa+nylXXfHFM2RmWj0EyvSWPOMBA54q119OVHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=emaxCUdOtZANk4pHnpN0rM7ULpOpkKabewHFVTOeRl8=;
	b=EcV6Y1C8OabPRm0dHDbSmFQwknrXRB+g+dDstjy+boO3WWk84cEjkcucyJw8AYb6TBRG
	 K1V6BI1A8XZnxXTODu2vfmmFxnxlY7Gkocx/xG4PPVRhDynRpJiZZh2Nk95SuCBh6Q+tN
	 Z7MKb8KDVW034laSBw4Q4mcnjYi7Yn8nIDdLSg0Rp7dbvjVC5og0fxSGlnwAO2plcbbGt
	 w5NHEjPEQYPoJYvqoGQCwFl9ZFC7vUNXcNXjJcwAOtczo+RhPECv3RLm7Y/2FYnUAVC+5
	 x+Td3sUOWlq3Ry0UNBassHxkGWvcFywEus0MMWe6agur9eiPSU1qLPsahwzXr0Yn3qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzAmmshj;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4561E606A33A
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 15:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4561E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzAmmshj
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4b563403c7eso440146fac.1
        for <git@vger.kernel.org>; Sat, 05 Dec 2026 07:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796483226; x=1797088026; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=emaxCUdOtZANk4pHnpN0rM7ULpOpkKabewHFVTOeRl8=;
        b=kzAmmshjBbZguU4NjakDB66/woTOv4beNGdqQgVgnTaztAXG9Gsb9eJRfqIUnfi+x2
         jrEADww+ZX0xoSV6vj2I3MO8y7ble1NsO5Gf16t/iEEzwiNNeqjNr59geBtqctb+F4Ls
         8dlMN0MgpyKV1QYMTJ9FPFQq3599T+MbbotJ9bLr6eaZZ/baM9Nygbsj+pNYUdDYduDK
         9cMxV5lcIj2EqLuzcyje8KImmP5/SptDTTOrpZMq0hYwkTcZx9SqOZlcdpnSpH3BA+AD
         VBFXDFd+SRzZfzxSh+R6qPsAZkxBnMvQ01iTs8omdgbufoaohNfcJSYg0tEaWxqBGuwC
         8pMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483226; x=1797088026;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=emaxCUdOtZANk4pHnpN0rM7ULpOpkKabewHFVTOeRl8=;
        b=vPJRBTzJHYhWeyUebldOznOn1ntTuTAaVaTMP2MY/lkhLy8lFwVZv9bHza2zUA+7bQ
         hKkzTOidwIuYxZpkdqLxT+zrC8LmvfmHxNeGdGtEPH6pH1+IUFNxbDqePR0NczUYKfKR
         eaBckqa0368Mbv0oeJl4qJpEuWjWyhRu0nYa9dnNdO1k8h0+psk3Sl2mlfPWrVMIiZWP
         Povl7PJ1MPF4nbormWa2SJ12oCmMI1IDC6+uvkYaXcalB03HF6rqDIRKTlythk4wKVp2
         2NKhIPvu4CZ1ieP7cBcjsK/2dK9q5ugjT2jrX0W6HrGlKauOYIC6DpAaJAistkZwe4ue
         3o2Q==
X-Gm-Message-State: APuU4Z8JqFNJCNmWnCrg9y2FdHxb2Lbem3Z4k3JjVHMkcZ/0Paq5EhOw
	jE5ZxIFFCcA3zmCko29kcnPUE4ooD1KpT202/vdvO/3UgemtBoqbqd6SH6M89tij
X-Gm-Gg: AZFdTZee58HGnWv8qw7iE5tSt61b2FAW1RXbDTGNb70ray0hY23Rh0umWQJZ2QlLg9D
	U/K4z6Bb/eDtG6Ec84Wpoto+DhWrI1FMg9XTkRWu+LyurdgiNaLyaQ03QQQ2RCSq4Naqm30Qkpy
	p6oG52E1CNxFnuzb2eieslntwMljM/VqHb3cdXqhebHOm3Z6p/D06iZGLvzNcGtnUAYxqE0PzS6
	pOWVhkkVLWxPjlbQU41ooCYzO39yRqScFye0lMt+BDVRU23reF3JrFLVLqQ41Z2KWRTgH20U5yI
	g4/ZaQgxUNnrYeYKfNWZ2pIRyeUUWnwNzrzOoDp5wKCMPHRZFQa+LNZ8pTurwUzYCVAUkjff03m
	Jb/Ks9mdsV1X4JpERo3eBrDo42wCB+rC8u9Q3XxUx84A5SJKd5C6NqLZnU/ABX4JOd6JpJqFaj9
	9g2y5rbXC6yBQAv0QyK9kKs7pY8t2C+xFPtVlRFmBeZdglBkiFSj5SJF299A2EEvz2qy+hGxZsP
	MGcHysrRvjjZmwt5Xb/eBPmqLM4pze6mbU5bS49og37L2vHepSLKIi8O9hTyp6nbHACfCpGSHGv
	rN9XlPCxeSi7C6HXkiyo5LPs/SI99D889A==
X-Received: by 2002:a05:6870:24b:b0:490:35f6:2b8e with SMTP id 586e51a60fabf-4e3d5a418f4mr4783444fac.13.1796483226000;
        Sat, 05 Dec 2026 07:07:06 -0800 (PST)
Received: from [127.0.0.1] ([52.165.103.180])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bea3f11csm3802571fac.4.2026.12.05.07.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:07:04 -0800 (PST)
Message-Id: <8d85d97fe1db783ededfa8f94bcad7f9bb9700ae.1796483214.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2253.v5.git.1796483214.gitgitgadget@gmail.com>
References: <pull.2253.git.1791958171.gitgitgadget@gmail.com>
	<pull.2253.v5.git.1796483214.gitgitgadget@gmail.com>
From: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 05 Dec 2026 15:06:53 +0000
Subject: [PATCH v5 4/5] wrapper: add read_in_full_or_error()
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Phillip Wood <phillip.wood123@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Simon Richter <Simon.Richter@hogyros.de>,
    Aniket Gupta <aniketgupta3001@gmail.com>,
    Johannes Schindelin <johannes.schindelin@gmx.de>,
    Johannes Schindelin <johannes.schindelin@gmx.de>

From: Johannes Schindelin <johannes.schindelin@gmx.de>

Callers of the `read_in_full()` function want to read all requested
bytes, or get an error. However, limiting the return value type to
`ssize_t` is insufficient, as file sizes can easily exceed that type's
range.

For those callers that do not require the return value to report the
number of read bytes, add a new function, `read_in_full_or_error()`,
that returns a negative value to indicate failure and 0 for success.

Callers that do need to know that byte count can still call
`read_in_full()`, but will now abort to signal a programming error when
the requested byte count exceeds what `ssize_t` can represent.

Note that one of the callers that _did_ look at the byte count is
`should_prune_worktree()`, but since all it did was to write an error
message about a short read, I also converted it to call
`read_in_full_or_error()`. The result is a bit simpler.

Pointed out by Coverity.

Helped-by: Phillip Wood <phillip.wood@dunelm.org.uk>
Helped-by: Junio C Hamano <gitster@pobox.com>
Assisted-by: GPT-6.1 and GPT-6 Luna
Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
---
 builtin/blame.c          |  2 +-
 combine-diff.c           |  6 +----
 dir.c                    |  2 +-
 grep.c                   |  2 +-
 refs/packed-backend.c    |  4 +--
 strbuf.c                 | 10 ++++---
 t/unit-tests/u-wrapper.c | 57 ++++++++++++++++++++++++++++++++++++++++
 worktree.c               | 10 ++-----
 wrapper.c                | 49 +++++++++++++++++++++++++++-------
 wrapper.h                |  7 +++++
 10 files changed, 117 insertions(+), 32 deletions(-)

diff --git a/builtin/blame.c b/builtin/blame.c
index 1e753a0b60..ddc49d8d30 100644
--- a/builtin/blame.c
+++ b/builtin/blame.c
@@ -1006,7 +1006,7 @@ static void parse_default_ignore_revs_file(struct blame_scoreboard *sb,
 	}
 	size = xsize_t(st.st_size);
 	buf = xmalloc(size);
-	if (read_in_full(fd, buf, size) == (ssize_t)size)
+	if (!read_in_full_or_error(fd, buf, size))
 		oidset_parse_buffer_carefully(&sb->ignore_list, buf, size,
 					      sb->repo->hash_algo,
 					      peel_to_commit_oid, sb);
diff --git a/combine-diff.c b/combine-diff.c
index 717d537688..49202c6581 100644
--- a/combine-diff.c
+++ b/combine-diff.c
@@ -1073,7 +1073,6 @@ static void show_patch_diff(struct combine_diff_path *elem, int num_parent,
 			free_filespec(df);
 		} else if (0 <= (fd = open(elem->path, O_RDONLY))) {
 			size_t len = xsize_t(st.st_size);
-			ssize_t done;
 			int is_file, i;
 
 			elem->mode = canon_mode(st.st_mode);
@@ -1089,11 +1088,8 @@ static void show_patch_diff(struct combine_diff_path *elem, int num_parent,
 			result_size = len;
 			result = xmallocz(len);
 
-			done = read_in_full(fd, result, len);
-			if (done < 0)
+			if (read_in_full_or_error(fd, result, len) < 0)
 				die_errno("read error '%s'", elem->path);
-			else if (done < len)
-				die("early EOF '%s'", elem->path);
 
 			/* If not a fake symlink, apply filters, e.g. autocrlf */
 			if (is_file) {
diff --git a/dir.c b/dir.c
index ac246ced1d..1c9599c2bb 100644
--- a/dir.c
+++ b/dir.c
@@ -1190,7 +1190,7 @@ static int add_patterns(const char *fname, const char *base, int baselen,
 			return 0;
 		}
 		buf = xmallocz(size);
-		if (read_in_full(fd, buf, size) != size) {
+		if (read_in_full_or_error(fd, buf, size) < 0) {
 			free(buf);
 			close(fd);
 			return -1;
diff --git a/grep.c b/grep.c
index 1d75d31421..c1c33fc140 100644
--- a/grep.c
+++ b/grep.c
@@ -1964,7 +1964,7 @@ static int grep_source_load_file(struct grep_source *gs)
 	if (i < 0)
 		goto err_ret;
 	data = xmallocz(size);
-	if (st.st_size != read_in_full(i, data, size)) {
+	if (read_in_full_or_error(i, data, size) < 0) {
 		error_errno(_("'%s': short read"), filename);
 		close(i);
 		free(data);
diff --git a/refs/packed-backend.c b/refs/packed-backend.c
index 53511f2d91..ff7ef84109 100644
--- a/refs/packed-backend.c
+++ b/refs/packed-backend.c
@@ -543,7 +543,6 @@ static int refname_contains_nul(struct strbuf *refname)
 
 static int allocate_snapshot_buffer(struct snapshot *snapshot, int fd, struct stat *st)
 {
-	ssize_t bytes_read;
 	size_t size;
 
 	size = xsize_t(st->st_size);
@@ -552,8 +551,7 @@ static int allocate_snapshot_buffer(struct snapshot *snapshot, int fd, struct st
 
 	if (mmap_strategy == MMAP_NONE || size <= SMALL_FILE_SIZE) {
 		snapshot->buf = xmalloc(size);
-		bytes_read = read_in_full(fd, snapshot->buf, size);
-		if (bytes_read < 0 || bytes_read != size)
+		if (read_in_full_or_error(fd, snapshot->buf, size) < 0)
 			die_errno("couldn't read %s", snapshot->refs->path);
 		snapshot->mmapped = 0;
 	} else {
diff --git a/strbuf.c b/strbuf.c
index c3baa47b3f..55825d20e8 100644
--- a/strbuf.c
+++ b/strbuf.c
@@ -537,8 +537,12 @@ ssize_t strbuf_read(struct strbuf *sb, int fd, size_t hint)
 
 	strbuf_grow(sb, hint ? hint : 8192);
 	for (;;) {
-		ssize_t want = sb->alloc - sb->len - 1;
-		ssize_t got = read_in_full(fd, sb->buf + sb->len, want);
+		size_t want = sb->alloc - sb->len - 1;
+		ssize_t got;
+
+		if ((uintmax_t)want > maximum_signed_value_of_type(ssize_t))
+			want = maximum_signed_value_of_type(ssize_t);
+		got = read_in_full(fd, sb->buf + sb->len, want);
 
 		if (got < 0) {
 			if (oldalloc == 0)
@@ -548,7 +552,7 @@ ssize_t strbuf_read(struct strbuf *sb, int fd, size_t hint)
 			return -1;
 		}
 		sb->len += got;
-		if (got < want)
+		if ((size_t)got < want)
 			break;
 		strbuf_grow(sb, 8192);
 	}
diff --git a/t/unit-tests/u-wrapper.c b/t/unit-tests/u-wrapper.c
index 713ac0df92..28adfbdf8e 100644
--- a/t/unit-tests/u-wrapper.c
+++ b/t/unit-tests/u-wrapper.c
@@ -40,3 +40,60 @@ void test_wrapper__write_in_full_error(void)
 	cl_assert_equal_i(write_in_full(-1, data, 1), -1);
 	cl_assert_equal_i(errno, EBADF);
 }
+
+void test_wrapper__read_in_full_or_error(void)
+{
+	int fd = get_tempfile_fd(file);
+
+	cl_assert_equal_i(write_in_full(fd, data, sizeof(data)), 0);
+	cl_assert(lseek(fd, 0, SEEK_SET) == 0);
+	cl_assert_equal_i(read_in_full_or_error(fd, actual, sizeof(actual)), 0);
+	cl_assert(!memcmp(data, actual, sizeof(data)));
+}
+
+void test_wrapper__read_in_full_or_error_empty(void)
+{
+	cl_assert_equal_i(read_in_full_or_error(-1, NULL, 0), 0);
+}
+
+void test_wrapper__read_in_full_or_error_short(void)
+{
+	int fd = get_tempfile_fd(file);
+
+	cl_assert_equal_i(write_in_full(fd, "abc", 3), 0);
+	cl_assert(lseek(fd, 0, SEEK_SET) == 0);
+	errno = 0;
+	cl_assert_equal_i(read_in_full_or_error(fd, actual, sizeof(actual)),
+			  -1);
+	cl_assert_equal_i(errno, EIO);
+	cl_assert(!memcmp(actual, "abc", 3));
+}
+
+void test_wrapper__read_in_full_or_error_bad_fd(void)
+{
+	errno = 0;
+	cl_assert_equal_i(read_in_full_or_error(-1, actual, 1), -1);
+	cl_assert_equal_i(errno, EBADF);
+}
+
+void test_wrapper__read_in_full_short(void)
+{
+	int fd = get_tempfile_fd(file);
+
+	cl_assert_equal_i(write_in_full(fd, "abc", 3), 0);
+	cl_assert(lseek(fd, 0, SEEK_SET) == 0);
+	cl_assert_equal_i(read_in_full(fd, actual, sizeof(actual)), 3);
+	cl_assert(!memcmp(actual, "abc", 3));
+}
+
+void test_wrapper__read_in_full_empty(void)
+{
+	cl_assert_equal_i(read_in_full(-1, NULL, 0), 0);
+}
+
+void test_wrapper__read_in_full_error(void)
+{
+	errno = 0;
+	cl_assert_equal_i(read_in_full(-1, actual, 1), -1);
+	cl_assert_equal_i(errno, EBADF);
+}
diff --git a/worktree.c b/worktree.c
index 8cb8637b18..62b866c1a1 100644
--- a/worktree.c
+++ b/worktree.c
@@ -949,7 +949,7 @@ int should_prune_worktree(struct repository *repo,
 	int rc = 0;
 	int fd;
 	size_t len;
-	ssize_t read_result;
+	int read_result;
 
 	*wtpath = NULL;
 
@@ -982,19 +982,13 @@ int should_prune_worktree(struct repository *repo,
 	len = xsize_t(st.st_size);
 	path = xmallocz(len);
 
-	read_result = read_in_full(fd, path, len);
+	read_result = read_in_full_or_error(fd, path, len);
 	close(fd);
 	if (read_result < 0) {
 		strbuf_addf(reason, _("unable to read gitdir file (%s)"),
 			    strerror(errno));
 		rc = 1;
 		goto done;
-	} else if (read_result != len) {
-		strbuf_addf(reason,
-			    _("short read (expected %"PRIuMAX" bytes, read %"PRIuMAX")"),
-			    (uintmax_t)len, (uintmax_t)read_result);
-		rc = 1;
-		goto done;
 	}
 	while (len && (path[len - 1] == '\n' || path[len - 1] == '\r'))
 		len--;
diff --git a/wrapper.c b/wrapper.c
index 87e1b4bfd2..a03ad79144 100644
--- a/wrapper.c
+++ b/wrapper.c
@@ -283,23 +283,52 @@ ssize_t xpread(int fd, void *buf, size_t len, off_t offset)
 	}
 }
 
-ssize_t read_in_full(int fd, void *buf, size_t count)
+/*
+ * Read until count bytes have been read or EOF. On success, store the number
+ * read in out. Return false on an I/O error, with errno set.
+ */
+static bool read_in_full_1(int fd, void *buf, size_t count, size_t *out)
 {
 	char *p = buf;
-	ssize_t total = 0;
+	size_t remaining = count;
 
-	while (count > 0) {
-		ssize_t loaded = xread(fd, p, count);
+	while (remaining) {
+		ssize_t loaded = xread(fd, p, remaining);
 		if (loaded < 0)
-			return -1;
-		if (loaded == 0)
-			return total;
-		count -= loaded;
+			return false;
+		if (!loaded)
+			break;
+		remaining -= loaded;
 		p += loaded;
-		total += loaded;
 	}
 
-	return total;
+	*out = count - remaining;
+	return true;
+}
+
+int read_in_full_or_error(int fd, void *buf, size_t count)
+{
+	size_t total;
+
+	if (!read_in_full_1(fd, buf, count, &total))
+		return -1;
+	if (total != count) {
+		errno = EIO;
+		return -1;
+	}
+	return 0;
+}
+
+ssize_t read_in_full(int fd, void *buf, size_t count)
+{
+	size_t total;
+
+	if ((uintmax_t)count > maximum_signed_value_of_type(ssize_t))
+		BUG("read_in_full() cannot return %"PRIuMAX" bytes",
+		    (uintmax_t)count);
+	if (!read_in_full_1(fd, buf, count, &total))
+		return -1;
+	return (ssize_t)total;
 }
 
 int write_in_full(int fd, const void *buf, size_t count)
diff --git a/wrapper.h b/wrapper.h
index 726c5c2f6b..47d441e6c9 100644
--- a/wrapper.h
+++ b/wrapper.h
@@ -44,8 +44,15 @@ char *git_mkdtemp(char *pattern);
 int git_mkstemps_mode(char *pattern, int suffix_len, int mode);
 int git_mkstemp_mode(char *pattern, int mode);
 
+/*
+ * Return the number of bytes read, possibly short at EOF, or -1 on error.
+ * The requested count must be representable in ssize_t.
+ */
 ssize_t read_in_full(int fd, void *buf, size_t count);
 
+/* Return 0 on a complete read, or -1 with errno set (EIO on premature EOF). */
+int read_in_full_or_error(int fd, void *buf, size_t count);
+
 /* Return 0 on a complete write, or -1 with errno set on failure. */
 int write_in_full(int fd, const void *buf, size_t count);
 
-- 
gitgitgadget

