Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798824694;
	b=bWdfZTBI5Lf+VldyR6lal5BJb1UfjGac+Hqw1Bu3FcLglWn4S9cPIvPa4k6XGL3c7Uam
	 RqiKwhFcsjYyep0gYS0EGxgI/nV0CZCUefBKDtL706ZXLoJaKMPd9F4WeX70mpHi5XtE0
	 phFzynPhGN/yuo7M9qk8wPPlBCcAqePHP7O4BjYMhBdDQrSOoacj+tjPGWVMXxRPmfVY3
	 xx1J9DCP6igDCmfbLHOXfIqyjN2qja3M59pk1glVtdbUBIxEc0A1Y2S/MolPpFQ73SZrZ
	 SCWByV1gJgoMNQ9EVVSbCYAzMUnbT7hVRDDvG3GW/r5ec9VxTzY0Brp1SJKRdDEEv4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798824694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=SjRtmOZ9WbGESXTQJNdTZhDdtZ65f3AXH7zUvWcQs9E=;
	b=fvhIIFlvSonGTCLj1n7cY1ZrGcGIvE3tY9yLmJz88wdinzk9wVtH2Ih4hbwIlHNwLxIs
	 Tcg4tQdQ8YwPim5GMA0cl48lU65MUz5nxDqnxDAYbxfz5FK72HBJOh5NMM8wVvWusHwMC
	 C2+kmxMrLdIBqhaNhciJJehyIQuyPfmowAFQCVv3RsfnRzGHg9aqj4aKz3CYNnH+VeDlU
	 dl/Q3LgvRS4iXRVW0vE0N5c0t6Icbtt5MfdwkLcw4fVcRbOkxuDK+hYg4uiObMAVep4Ff
	 vtr3MlIbQOBYGK6bl3G8t1uY6L3iXIJ7yh0umqcZEuK5lyTrO8tB30W6NR6LgaDRdBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CewLsc7x;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1177606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 17:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1177606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CewLsc7x
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so3792072a12.2
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 09:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798824693; x=1799429493; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SjRtmOZ9WbGESXTQJNdTZhDdtZ65f3AXH7zUvWcQs9E=;
        b=CewLsc7xM1tDj1FkwJ2kZD3TB0xsWDmtvtPRKgvX/qx9ScVMml3PWkPDLD9GksakA3
         sekb+tIu4BMgGu1x1QkkLJT6hDOIs4R177j4IKhMuhSWBKLSAByqaoT2QA68YwVqYoOV
         NikCbgFNwix6wn6XAeUDC6spll/zu65RMH2SVe1vgvYMeCU/TdYLyxpR7c6f07gEZAUR
         Xe5ZY3YnQQR2kjKAsxxIr4C8P1BKWa1JyLJN30efEcHX2+qAbpil3E9zZQbEjTA6RiDI
         oB5HXcJeZgPu2yFb/foyXCVBxiP35WMjAr9kv+Jcs8DyO5bAnVg1euPZCT4k5RhEU7dy
         Ue9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798824693; x=1799429493;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SjRtmOZ9WbGESXTQJNdTZhDdtZ65f3AXH7zUvWcQs9E=;
        b=G9FfBPGC3IbtC++CV7GIqbn1onuVq2euDrHzbxiA8bLT5LXOA9trdjoD6YUwmXxeIF
         M3XLs21LlCzzVJvXp8ULEh79ajTfSuVZHxy5uQ9rcvQ38pCvofbO3S6uWT30bMtTUhWR
         84e8tAW2meDjEACQAq4JLBHpgZcqiWerRIJlob3hWzA29wHKsEKIdWxTsmhd65ZbCqg2
         QVd3AMPaVYR2Z1PntFZvs8M77Ctv7/uC+HRswS7X6Pfu/rOfZ1RX48Od9PqJj1q+3Ljn
         iqw5hg2FW7zFF05hxaBolyGgmrh+VzwZcAk3lnCeDBVx7KrN13nvA8fud4RfcihzeF02
         6i5w==
X-Gm-Message-State: AB4q+uGHloTHJvK8AzomsLzgnLZZgDtndlamRGP1ZGUQwMjLQAqCCBfz
	Ko019JNUUdOjuGRhBT+1h5VS3l1Ct5XfI50NTntJQ2E86FKalhcYGSwVhl6qS8J6
X-Gm-Gg: AZFdTZeJt+OdP1rXSetD6yOVHNNRVEmKRFy3ZdiUXOpXn/AgpIsAF0YM+JH4HFRzf4H
	1ljlVsUxBVQy4m6QqIW7STl7v6Pu7TlbX1iMM5Wef5V1lgC3+x8Qc7H70oYPxEnYWRK5WloOsuz
	YoUtcPiMFvthVqjiiCdObt64sCsaOgL/bF6oeHM/xzCwvWYhGvADqIfL/AOWeLNdw4zffXxePN1
	n+f7fFcO1IyAt5c5jlELKQ+Wqhf/kyTJogGcqGwMgC8jbbUb15irI3Amqevc9I/Yqq0kGNl7lcq
	tMfByy9SVhcWwVYXvFwBjCrZdWViNd84RultHq/B4bXUzwKRZ6FYYAqrAJdGK/uEUP347nDoSuk
	Nm6eV2JzGWIVI6ffQxNDpXnNOgdV5NhmI7Hs4Lmyn4HmdO/3wRkdL83L4w/1x7xSe0OjQXIi48p
	UDqjkqlIttM4GMNDdorm2NiV3lXY/gYXWsmZW8ZYKHegmnJq2jg+gJ2A2ZPeNsMjckO0DUYfnfU
	hupr3btGN1KaTHsli+KWpHiVKb6Am0sDsIqqjTVdrecu1CPdM9Y1HUKVqI5ACJpTNiI4RaJmLHO
	PaEI919CGRb2wWD2+o83EMGBnxExY7l6wrCg6uiVg8GXjpWajZJxEKBGABh1IklzgM3N7yfORy/
	TJsit53G/zCL5ct7qFhgp05f1q6I3mugg3mQOZaeXivQOc+A=
X-Received: by 2002:a17:90b:1f84:b0:3b0:9deb:d994 with SMTP id 98e67ed59e1d1-3bbbb7ddd34mr23722097a91.64.1798824692704;
        Fri, 01 Jan 2027 09:31:32 -0800 (PST)
Received: from google.com (233.131.125.34.bc.googleusercontent.com. [34.125.131.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bd26279561sm5522684a91.11.2027.01.01.09.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:31:31 -0800 (PST)
Date: Fri, 1 Jan 2027 18:31:29 +0100
From: Jonathan Nieder <jrnieder@gmail.com>
To: Nicolas Sigounis <nicolas.sigounis@gmail.com>
Cc: git@vger.kernel.org, Paul Gevers <elbrus@debian.org>,
	Ian Jackson <ijackson@chiark.greenend.org.uk>,
	Jeff King <peff@peff.net>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: git invokes hook scripts with SIGPIPE ignored
Message-ID: <azfiZKc1uG1DfxMu@google.com>
References: <27294.41562.886194.838010@chiark.greenend.org.uk>
 <CAGaRcztnmmkuZ7_caz98vfGVVVyDUcOsEpELJyqPQu4sBVoeeQ@mail.gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGaRcztnmmkuZ7_caz98vfGVVVyDUcOsEpELJyqPQu4sBVoeeQ@mail.gmail.com>

Hi Nicolas,

Nicolas Sigounis wrote[1]:

> Cause: run_processes_parallel(), which runs the hooks, ignores SIGPIPE
> around its whole loop (upstream ec0becacc9). That is meant for writing to a
> hook that exits before it has read all its input. But the same loop also
> starts the hooks, and start_command() deliberately leaves ignored signals
> ignored in the child. So every hook inherits it. Git's own handler hid this
> at first. It became visible with 2226ffaacd93, the commit Jon found, which
> puts the "ignore" on top of that handler.
>
> It affects every kind of hook I tried: pre-receive, update, post-receive,
> reference-transaction, pre-push, pre-commit and post-rewrite. A pipeline
> like "seq ... | head" in a hook then prints "write error: Broken pipe". Git
> 2.47.3 in trixie is fine.
>
> The attached patch adds a flag to struct child_process that gives the child
> the default handling again, and sets it for the children of
> run_processes_parallel(). git itself keeps ignoring SIGPIPE. That matters:
> I first tried to limit the "ignore" to the moments when git writes to a
> hook, but then a client that disconnects during a push killed a running
> pre-receive or post-receive hook. With the attached patch those hooks run
> to the end, as they do now. It also adds a test, which fails on 2.55.0-1
> and passes with the patch.
>
> With the patch, git's whole test suite passes here (1046 test files, 148 of
> them skipped, for example because p4 is not installed). I did not run
> dgit's autopkgtest.
>
> To answer Paul's question: I found no upstream report of this, and the
> patch also applies to upstream master, which still has the problem. I have
> not sent it there.
>
> The patch and these tests were done with the assistance of an AI.

Thanks for writing this!  I'm forwarding to the git mailing list for
discussion in the context of [2].

> Description: Start hooks with the default SIGPIPE handling again
>  run_processes_parallel() ignores SIGPIPE while its children run, and
>  start_command() leaves ignored signals ignored in the child, so every hook
>  inherited that. Reset it in the child only. git itself keeps ignoring it, so
>  a client that goes away does not stop a running hook.
>
> Bug-Debian: https://bugs.debian.org/1147088
> Last-Update: 2027-01-01

May we forge your sign-off?  (See Documentation/SubmittingPatches
section [[sign-off]] for what this means.)

> --- a/run-command.c
> +++ b/run-command.c
> @@ -852,7 +852,8 @@
>  		 */
>  		for (sig = 1; sig < NSIG; sig++) {
>  			/* ignored signals get reset to SIG_DFL on execve */
> -			if (signal(sig, SIG_DFL) == SIG_IGN)
> +			if (signal(sig, SIG_DFL) == SIG_IGN &&
> +			    !(sig == SIGPIPE && cmd->default_sigpipe))
>  				signal(sig, SIG_IGN);
>  		}
>  

So, I think our "I think the root of the issue is that we should not
be trying to propagate SIGPIPE to the child in this case at all" in
the patch this is fixing may have overshot a bit - we might not want
to propagate SIGPIPE from git to there, but that doesn't mean we want
to prevent the child process from internally making use of SIGPIPE
in its own operations.

Fundamentally that is a problem in the Unix signal handling model,
that inheritance of signal disposition forces child processes to
defend against an unexpected case.  I am personally of the view that
it's hopeless to expect every parent process to work around this, and
that (except in cases involving setuid style privilege boundaries) the
child is responsible for defensively-enough figuring out what to do
when called in these "nohup" style situations.  Hence I would
recomment dgit (the motivating example) operating more defensively -
after all, we can imagine a parent of the git process changing signal
disposition, too.

_But_ that shouldn't prevent us additionally in Git figuring out what
behavior follows the principle of least surprise.

In that spirit, I agree that since what we want is to get EPIPE
instead of SIGPIPE when writing to a dead hook's input, and since
changing whether the hook receives EPIPE or SIGPIPE is only a side
effect here, distinguishing between parent and child signal
dispositions is a step in the right direction.

What I'm less sure of is whether this patch implements it at the right
layer and in a simple and intuitive enough way not to cause additional
unintended side effects.  Thoughts very welcome about that.

> @@ -1663,6 +1664,9 @@
>  		pp->children[i].process.stdout_to_stderr = 1;
>  	}
>  
> +	/* run_processes_parallel() ignores SIGPIPE, the children should not */
> +	pp->children[i].process.default_sigpipe = 1;
> +
>  	if (start_command(&pp->children[i].process)) {
>  		if (opts->start_failure)
>  			code = opts->start_failure(opts->ungroup ? NULL :
> --- a/run-command.h
> +++ b/run-command.h
> @@ -152,6 +152,13 @@
>  	 */
>  	unsigned close_fd_above_stderr:1;
>  
> +	/**
> +	 * Start the command with the default SIGPIPE handling, even when it
> +	 * is ignored in the parent.  An ignored signal would otherwise stay
> +	 * ignored in the child.
> +	 */
> +	unsigned default_sigpipe:1;
> +
>  	void (*clean_on_exit_handler)(struct child_process *process);
>  };
>  
> --- a/t/t1800-hook.sh
> +++ b/t/t1800-hook.sh
> @@ -1228,4 +1228,14 @@
>  	git push ./parallel.git "+refs/heads/*:refs/heads/*"
>  '
>  
> +test_expect_success 'hooks start with the default SIGPIPE handling' '
> +	test_when_finished "rm -rf sigpipe.git" &&
> +	git init --bare sigpipe.git &&
> +	write_script sigpipe.git/hooks/pre-receive <<-\EOF &&
> +	"$PERL_PATH" -e "print qq(SIGPIPE=) . (\$SIG{PIPE} || qq(DEFAULT)) . qq(\n)" >&2
> +	EOF
> +	git push ./sigpipe.git "+refs/heads/*:refs/heads/*" 2>err &&
> +	test_grep "SIGPIPE=DEFAULT" err
> +'
> +
>  test_done

Thanks,
Jonathan

[1] https://bugs.debian.org/1147088
[2] https://lore.kernel.org/git/20260408172055.GA2293804@coredump.intra.peff.net/
