Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826821;
	b=c3ElDhmtXVZEJ/wx/6cepk9zlWpo0PO3fs2camYeGEQyX9RGoH6fbB+BF/iaQRd1vhJ9
	 DwSzA8HmPyfEinz9tXyC9d4Z2ymEM4aJOz6GyrqBwo7yzHNWoW3v/mcc31FbDgXRmvPJz
	 q2SDNkG9bkg+2tIN5dW7jwykml4fzQ8Kv5Z21nN5jKg3YQdR44yMReaqT8ku24oMkheC/
	 wOkVevhHnHF0HMfCuNNSftknATuX0ZgO3eUel1Hp0AN98gE1QAMXF2nucdS5PnA9o/lnB
	 uNzTf3N37TPqhk2Du/A32RHCFYaaaR8+AUaDYyInyxsqVcxod+822J2oEusnlO3pkWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qHzqeUHtK47DZoEtR06gtrmAUcnvFz72Dta+XGzlUVk=;
	b=HbIlYY/UITFXll4ivvumH+tvl8ZSGG4CXlRp6k3Tc/zZnsVwlVCtb8CDrjN/A4ojTQ8F
	 wgVh/5KcJR5SKtUwpxvZ3BhsUzyUob/ODa5GQkngc8WJeFMwpFUhybe81zoglCKRoWwTt
	 pmGc6c5x6/Jria/gN+Z3YX4PzNJWB1GvePLQg322WAEPSGSjclXyBTfCuUxYR1EPNrNxW
	 UHzC4JTHxz/2BKk55HpGSv5fUf21EYdBBQb8VHIH87oHtPcEv6T95uO3dxsiAR8wWu2Oc
	 Kfe66Muxx1PINXriN+rJD2xOAJXOxfhKnBIKHFugFVkPGhxBtWi2WSkaWZHPv3QmYnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UeXGgeLT;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C24606A336
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 14:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C24606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UeXGgeLT
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a357b1c649so657088f8f.3
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 06:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826819; x=1797431619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qHzqeUHtK47DZoEtR06gtrmAUcnvFz72Dta+XGzlUVk=;
        b=UeXGgeLTvKJ1EJPtx1h14Os3KNR5b5JAHZvIze5J5sx4RVqzHLaUqQxji8WXInTRMS
         lUcFn/69wJlXiF+eytqcXGeWshFE3Tjn0VwvpcwgQvMyOqK/0hZGj1SC4XJmqiOW5Drh
         DR2ZHdzTgnvL0b2E4uBjRzFBUswfKrGfmWKwFtnqIb78YdtMfxp3M4nbM47c/JdvQbyS
         ibf8a40m9aBiN96RIwJqo8PXrjcrj11qslqjUhYtmCuL5qfb5ny4dTY/bEB6hL75ujks
         NtVjf3Uc5XW5jwPHviZQB9tE5dO0zI7uvWlyFLgbnGk/t/A1oeMgTYVuDrL9zonj1lec
         G7ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826819; x=1797431619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qHzqeUHtK47DZoEtR06gtrmAUcnvFz72Dta+XGzlUVk=;
        b=td4mh6ss5+Vp4l7mNCFytSmHU6P02loWaCt2Gujvj6Y9KKt9uwNVGHXIFWUaldSO+G
         vJItiQlyRIpx4uEyoTTBHQ1knpJFq53vctZN7EQdZUcP1dbW4+RC5JMd3m3qLG4GSnLF
         O/1aPY0lzyVfm1D/whJtIzevQcjGF5vuJaNV8YyubWk9zKVKXElq7Xak5NPd38yPwtpc
         vbC5pUbwQxqW49a5gRP4qJy6Qo0lr0i34Ir1taAs/bTknhRn1RwBy5b1b10FRj4Oa+Ne
         0Z7828jST8N4Pjc6EU2CmfJoysxqStkQujd64wJTD3xApjY2023WhcMmnXH+TYT2ucDC
         YzQg==
X-Forwarded-Encrypted: i=1; AL+hErHCfrXkefaeNY68UiQSLu9Nnut8r3fH3vrksPkIIF42nSfM08YNmjXUsDaRztzt8fgcLYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxm/p6pCYxKvehkVzcda/mQq5RLyFZvcVLwDQ4IVh9rCd+99Yb
	5IHY38FVENOdpYx2Z5kAsTUU/KSJ8z0O3yjgbYYWst8zA8Qyp/IGgdoqUoS7lg==
X-Gm-Gg: AZFdTZcmjjC8Gz83S4Gtb8us0OVNhnHhomkjIRo2afA2IpxSWEKrUqZdET4Cw0bpxbz
	YZ3EANZ/DQ7RZOqN6JuwwZDriNJqUxeZ3uBQKO5xTJhPp6e7AhicaKWqHNwvYBpZEYlDX0tTrlL
	gGnvCI3IQz+AFvvuOIej8nCEMTfVcJ+odTgIEg5rsbqJARJKMhcURkVNEWIc529RBzmyC/sMddc
	hmfbP1C3DDvBYWXWKd5rG28XxQaZwp7TQkRoBFLIQgJ2rW8uSJFReJMDPjstS60GIKScRhJ/T32
	doqto3fmKZUxwj3HBM9qwGElEpLPsH3c5kA0zunNt/x1f1KnGjewK7OiuO+dgGYhSMZcTe6uYky
	2q+j+N/Kf1Q+QyALTy8Vkpzhrd0/o/HkgN7KgKdvrZscXVYm/kvsHrIcYpFlzu1aEnF5VHZGVs2
	Fs4n+kP+CIdLR/trHIHc4X5p+okUYG6O5RaAYoxI4JEUVf5UhUfJaYaLmaCFbDg9dBKx88xjYcv
	F5W9JAWcTSliJ5DJ+5i/xtU8HE8EDnKThL8+lI/zWuNC4YERi4YW2pozhZ1vpGblL+j1ui1HpRu
	InegoS1OgHOHn0zKoxv3zOmNnJUUraoG4btTBBKnjar5cZrhQW+JFhplQorxgxlHLQUlT5kLKaW
	WIjltMQ==
X-Received: by 2002:adf:e189:0:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4e0453c71efmr5904829f8f.13.1796826818668;
        Wed, 09 Dec 2026 06:33:38 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f? ([2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671555sm6319286f8f.25.2026.12.09.06.33.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:33:37 -0800 (PST)
Message-ID: <5e61e9c3-b7f8-4775-9041-6fe56ecbeb39@gmail.com>
Date: Wed, 9 Dec 2026 14:33:30 +0000
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: phillip.wood@dunelm.org.uk
Subject: Re: [PATCH v4] Makefile: let ccache cache objects built with the
 precompiled header
To: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
 git@vger.kernel.org
Cc: Ben Knoble <ben.knoble@gmail.com>, Patrick Steinhardt <ps@pks.im>,
 Harald Nordgren <haraldnordgren@gmail.com>
References: <pull.2464.git.git.1793104847288.gitgitgadget@gmail.com>
 <pull.2464.v4.git.git.1796723016575.gitgitgadget@gmail.com>
Content-Language: en-US
From: Phillip Wood <phillip.wood123@gmail.com>
In-Reply-To: <pull.2464.v4.git.git.1796723016575.gitgitgadget@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Harald

This version looks good to me. I tested it with clang and DEVELOPER=1. 
The cache is now used when switching back to a branch that was 
previously compiled, even when the other branch rebuilds the precompiled 
header.

As we add -fno-pch-timestamp even when NO_PRECOMPILED_HEADERS is set, I 
also tested that combination to make sure the compiler didn't complain 
and it seems to work fine.

Thanks for fixing this

Phillip

On 08/12/2026 09:43, Harald Nordgren via GitGitGadget wrote:
> From: Harald Nordgren <haraldnordgren@gmail.com>
> 
> Since 8d3a673147 (Makefile: precompile "git-compat-util.h",
> 2026-09-15), rebuilding Git with ccache is almost as slow as building
> it without. ccache refuses to cache a compilation that uses a
> precompiled header unless its "pch_defines" and "time_macros"
> sloppiness is enabled, so it runs the compiler for nearly every object
> file, even after a "make clean" in a tree it has already built.
> 
> Both settings are safe for our build. The precompiled header is only
> pulled in with "-include" ahead of the source file, so no "#define" in
> a source file can come before it, and none of our sources use
> __DATE__, __TIME__ or __TIMESTAMP__.
> 
> Enable them whenever we build with the precompiled header.
> On my machine, "make clean && make -j8" with a warm cache goes from
> about 100 seconds to under 30.
> 
> Clang also records the modification times of the headers in the
> precompiled header. After switching to a branch that changes one of
> them and back again, ccache then misses for the precompiled header and
> for every object built with it. Build the precompiled header with
> "-fno-pch-timestamp" to leave them out. Clang uses the modification
> times to reject a precompiled header that is out of date, and make
> rebuilds it in that case anyway.
> 
> Only DEVELOPER builds know which compiler they run, so only those pass
> the option. Clang has had it since 3.9. Require clang9, because Apple's
> clang reports its own version numbers and its version 9 is the first
> one based on a newer Clang than that. On my machine,
> "make -j8 DEVELOPER=1" after such a round trip goes from about 170
> seconds to under 15.
> 
> Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
> ---
>      Makefile: let ccache cache objects built with the precompiled header
>      
>      With ccache, building after switching between two feature branches gets
>      about 6 times faster. The first build of each branch gets about 25%
>      slower while ccache fills its cache.
>      
>      Changes in v4:
>      
>       * Drop the compiler probe that ran on every make. config.mak.dev now
>         adds -fno-pch-timestamp for Clang 9 and later, so only DEVELOPER
>         builds get it.
>      
>      Changes in v3:
>      
>       * Build the precompiled header with -fno-pch-timestamp when the
>         compiler accepts it, so Clang builds also hit the cache after
>         switching branches and back.
>      
>      Changes in v2:
>      
>       * Move the CCACHE_SLOPPINESS export from the precompiled header targets
>         into the ifndef NO_PRECOMPILED_HEADER block.
> 
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2464%2FHaraldNordgren%2Fmakefile-ccache-pch-v4
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2464/HaraldNordgren/makefile-ccache-pch-v4
> Pull-Request: https://github.com/git/git/pull/2464
> 
> Range-diff vs v3:
> 
>   1:  2190ea49ec ! 1:  1c19ba3fae Makefile: let ccache cache objects built with the precompiled header
>       @@ Commit message
>            precompiled header. After switching to a branch that changes one of
>            them and back again, ccache then misses for the precompiled header and
>            for every object built with it. Build the precompiled header with
>       -    "-fno-pch-timestamp" when the compiler accepts it. Clang uses the
>       -    modification times to reject a precompiled header that is out of date,
>       -    and make rebuilds it in that case anyway. On my machine, "make -j8"
>       -    after such a round trip goes from about 140 seconds to under 20.
>       +    "-fno-pch-timestamp" to leave them out. Clang uses the modification
>       +    times to reject a precompiled header that is out of date, and make
>       +    rebuilds it in that case anyway.
>       +
>       +    Only DEVELOPER builds know which compiler they run, so only those pass
>       +    the option. Clang has had it since 3.9. Require clang9, because Apple's
>       +    clang reports its own version numbers and its version 9 is the first
>       +    one based on a newer Clang than that. On my machine,
>       +    "make -j8 DEVELOPER=1" after such a round trip goes from about 170
>       +    seconds to under 15.
>        
>            Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
>        
>       @@ Makefile: PRECOMPILED_HEADER_GCH := $(addsuffix .gch,$(PRECOMPILED_HEADER))
>         ifndef NO_PRECOMPILED_HEADER
>         PRECOMPILED_HEADER_USERS := $(filter-out $(COMPAT_OBJS) $(REFTABLE_OBJS) $(patsubst %.c,%.o,$(THIRD_PARTY_SOURCES)),$(OBJECTS))
>        +export CCACHE_SLOPPINESS += pch_defines,time_macros
>       -+no_pch_timestamp_check = $(shell $(CC) -Xclang -fno-pch-timestamp \
>       -+	-c -x c /dev/null -o /dev/null 2>&1; \
>       -+	echo $$?)
>       -+ifeq ($(no_pch_timestamp_check),0)
>       -+PRECOMPILED_HEADER_CFLAGS = -Xclang -fno-pch-timestamp
>       -+endif
>         endif
>         
>         dep_files := $(foreach f,$(OBJECTS) $(PRECOMPILED_HEADER_GCH),$(dir $f).depend/$(notdir $f).d)
>       @@ Makefile: compdb_args =
>         
>         $(PRECOMPILED_HEADER_USERS): %.o: %.c $(PRECOMPILED_HEADER_GCH) GIT-CFLAGS $(missing_dep_dirs) $(missing_compdb_dir)
>         	$(QUIET_CC)$(CC) -o $*.o -c -include $(PRECOMPILED_HEADER) -Winvalid-pch $(dep_args) $(compdb_args) $(ALL_CFLAGS) $(EXTRA_CPPFLAGS) $<
>       +
>       + ## config.mak.dev ##
>       +@@ config.mak.dev: DEVELOPER_CFLAGS += -Wunreachable-code
>       +
>       + ifneq ($(filter clang9,$(COMPILER_FEATURES)),)
>       + DEVELOPER_CFLAGS += -Wcomma
>       ++PRECOMPILED_HEADER_CFLAGS += -Xclang -fno-pch-timestamp
>       + endif
>       +
>       + ifneq ($(filter clang4,$(COMPILER_FEATURES)),)
> 
> 
>   Makefile       | 3 ++-
>   config.mak.dev | 1 +
>   2 files changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/Makefile b/Makefile
> index 4c84eea6e2..d137ade3cb 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -2906,6 +2906,7 @@ PRECOMPILED_HEADER_GCH := $(addsuffix .gch,$(PRECOMPILED_HEADER))
>   
>   ifndef NO_PRECOMPILED_HEADER
>   PRECOMPILED_HEADER_USERS := $(filter-out $(COMPAT_OBJS) $(REFTABLE_OBJS) $(patsubst %.c,%.o,$(THIRD_PARTY_SOURCES)),$(OBJECTS))
> +export CCACHE_SLOPPINESS += pch_defines,time_macros
>   endif
>   
>   dep_files := $(foreach f,$(OBJECTS) $(PRECOMPILED_HEADER_GCH),$(dir $f).depend/$(notdir $f).d)
> @@ -2944,7 +2945,7 @@ compdb_args =
>   endif
>   
>   $(PRECOMPILED_HEADER_GCH): %.gch: % GIT-CFLAGS $(missing_dep_dirs) $(missing_compdb_dir)
> -	$(QUIET_CC)$(CC) -o $@ -c $(dep_args) $(compdb_args) $(ALL_CFLAGS) $<
> +	$(QUIET_CC)$(CC) -o $@ -c $(dep_args) $(compdb_args) $(ALL_CFLAGS) $(PRECOMPILED_HEADER_CFLAGS) $<
>   
>   $(PRECOMPILED_HEADER_USERS): %.o: %.c $(PRECOMPILED_HEADER_GCH) GIT-CFLAGS $(missing_dep_dirs) $(missing_compdb_dir)
>   	$(QUIET_CC)$(CC) -o $*.o -c -include $(PRECOMPILED_HEADER) -Winvalid-pch $(dep_args) $(compdb_args) $(ALL_CFLAGS) $(EXTRA_CPPFLAGS) $<
> diff --git a/config.mak.dev b/config.mak.dev
> index eecb12c111..53c1ac1f08 100644
> --- a/config.mak.dev
> +++ b/config.mak.dev
> @@ -43,6 +43,7 @@ DEVELOPER_CFLAGS += -Wunreachable-code
>   
>   ifneq ($(filter clang9,$(COMPILER_FEATURES)),)
>   DEVELOPER_CFLAGS += -Wcomma
> +PRECOMPILED_HEADER_CFLAGS += -Xclang -fno-pch-timestamp
>   endif
>   
>   ifneq ($(filter clang4,$(COMPILER_FEATURES)),)
> 
> base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183

