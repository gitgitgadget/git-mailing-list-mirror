Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098335;
	b=uRlZQdu0Jj65SFZLbw6Dtbcd56KAahT7CQwW4afeFZY2+xQv8U7c/rHsdr0DUZXzTYlV
	 rNtHOmnghaCzP9ryStdqHyDvdmdJzY1278vsNZasUNa4yLiH22eFm69daQKMtLxDBCfia
	 ts3yCH3w3xlrcqrsyjIQ+aBBNNxtzgTn5wKZ+6n/4DSFZ2Oxb7TPH31an1PplR9a4kLpr
	 Tx22rlVt+3tshhmSEPAEquarNU2zhcdi+41yFcMP7LrYs+9KM3WxRMigKCy5rcYOxLPG2
	 tBvRO5H6SBAar3HoRoiwWugOKpQ1outKI71WyFR5DZkSSe3ti2aa5YM+nTlo/KE04aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/IeH0aLWoLoRxx9yEEBh5gKDKTxRUsrPuETfUBldU54=;
	b=rNyesOQJDY2FAJnXED1O0r6jwFQGMQy8rAfhO0xLtlPnngbCibPeCewCn12RFwp9UjE8
	 vs6caDQcf1nbMi733QF/yj3PSDn6L4xPnrTQxWF4uX0JHsCgbLVgkMDeh1UZREKOwPFxp
	 4yd+D+zQIBaWgtsjP9xSqOPS6D9Vly+WvRVJcTRyThL/ZauCylcJMS+oDjLMp5JFNHwCs
	 gr7+dfWTIY8vDG8U32YzDPFK3sR0gnqnz/xIj9bmQAMaygVLCX0aVtl6a2OGsfFMAzlrA
	 4hOzAaefNTYFUDxNHmImz7RjGjGMYReQ7Khb+yNcdl/DW85b6+9RONhPvZAIccmoYgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4C84pIn;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AA8606A31A
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 07:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61AA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4C84pIn
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso1565166a91.2
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 23:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798098335; x=1798703135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/IeH0aLWoLoRxx9yEEBh5gKDKTxRUsrPuETfUBldU54=;
        b=p4C84pIn/Hfy6N9RyTCamarX804HdTf/Fw5q92YLqRfhmifpm3EZptnPLhriehl8Nu
         jhBs61qvp3VXW4IcL7RKONyLIkWSqpeoRKAi0iGDVUAexxHELnASruXYBjCs0SK290jt
         fHEO/c/0ajkVTy1EQngQqx+XqFK1pwjDZFfc0GN7lYh2vMgF+NyD3/3tnVH7ZPFlolEZ
         KXfApsTAS0nVRXEkMWeHxxb+pZ4Urpxp1ghkAG0TJLQsT2K0B34QlIa96nC9QW/dQx3e
         udjeglMY7dFWh1m7+gMJ20rdVi0NQBaP22dRduM0TuapEm5RwZkt/GPn9TmgEOiO/A46
         iUtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098335; x=1798703135;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/IeH0aLWoLoRxx9yEEBh5gKDKTxRUsrPuETfUBldU54=;
        b=2oLxVwf4bcsey/392AjOOKRUSx51vjDBek4wDH/n3zdwA7IxyU0g1iwoGD9iCYK07N
         UtSBNE0n/JxBGIeWxrhF/7+NmsK1mp2cQf05xxW58MBNXh3SYuKUH/s/maPGtUno7wZu
         Jjpzw5BxJR+qaz7Eon811LcAzW4tP8h/p7IGSuUKD/ruCGSxFwJ+DBGayv52TtXUwG67
         wIw15f+kDfJ0deuV8pwJUKY0ofyzdEbIQFTWusuhUT/JcyjKkwRm2InEDA73vuijojkb
         Kc6RFtQSv0BrfuihZtCUkUNXM7/cP5CQjzxSfF2o8pR2+rq5QxCz5RK774+0pcn984Es
         0g7Q==
X-Gm-Message-State: AB4q+uGxfOCunlO8uThp9lWJgtM7/BP2HkHbRFNDj/Mb7o3f+isI9gMY
	1vVs9WsSJJO6SQ0gfPSkRD/GtTjzcM4bLql7muYP74dztNMZmF5D9VmEYasKCw==
X-Gm-Gg: AZFdTZc+hZUeny+yM4alT+qWYUnhc+mu3B3pojplSnilJc8c9Bo9YWo3W/Noy022ptx
	TN0nQ5fueR2LXulkw/fDWPU3KfjzbQ4r/NsAEgKV9zwl+iSo2l4frk8Icv1KdVQGKvRHOjO47a6
	6drpD5eqBjtj3tMycWsk/DeTg+y+vbyOgV79y2ut9MnJY9MZ4Zpj+K4DEoDavOlviNHBxBHzlqU
	sLCoakVHFfAB0tZAKyVzp+yVCjL9OGRePOFmvglZmxeN805u83GBqbQapexXHWJc5QDuHXUJqSy
	oRP3uHjzWUzDh9Px3Ty01hdWi0Z6w/C6ytSnVDVZQkdwS2N5uRNTlu5VRyEF3kFmrB6PHrepd6f
	0/ABVpGL2MaF3LJ38Li7v26c9eVMmSAZxgtltoCtOnxwghhNXEsuT0nwkPb9nh7le3himjaUEVj
	Di0iNno2nZ0+ixabAQjG3tLnzTOVcbIrYUhFObB0IDncvhneZLRs3ZaW4celSddg4k59YLtE8c0
	+TeYGCE9KETgBRUl2tD02UDbVlxc/fml2MEvxqKnjSmJiyPg8LwJHfnxlcNTfK6FrVhDvyJLvtn
	mQJtMd2FjLJ5B97LM9ahjnQc9dX3wXGCOwvO4y6r6Uu8NKn8dtN1TbUVf/PcrFAAEwsxGN2NJS6
	ZVvBQGVfRybCgbC/kjq9+ituDCzHuFdC4gnB6zEeiCTgCDX1csKi5IEQtvoUAKYZdJw==
X-Received: by 2002:a17:90a:d2ce:b0:3bb:c384:ca24 with SMTP id 98e67ed59e1d1-3bbc384d715mr5734879a91.32.1798098334673;
        Wed, 23 Dec 2026 23:45:34 -0800 (PST)
Received: from ?IPV6:2406:7400:12b:ddd7:682d:3b0e:b023:3ada? ([2406:7400:12b:ddd7:682d:3b0e:b023:3ada])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm11883798a91.0.2026.12.23.23.45.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 23:45:34 -0800 (PST)
Message-ID: <f021875d-fe21-4785-96aa-8a0c4af46640@gmail.com>
Date: Thu, 24 Dec 2026 13:15:29 +0530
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
Subject: Re: [PATCH v2 1/3] t0000: use here-doc snippets to improve
 readability of subtests
To: Junio C Hamano <gitster@pobox.com>
Cc: Git mailing list <git@vger.kernel.org>, Jeff King <peff@peff.net>
References: <20261221-ks-expensive-lock-setup-test-v2-0-1884aa0b429e@gmail.com>
 <20261221-ks-expensive-lock-setup-test-v2-1-1884aa0b429e@gmail.com>
 <xmqq33rq8c6k.fsf@gitster.g>
Content-Language: en-US
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
In-Reply-To: <xmqq33rq8c6k.fsf@gitster.g>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 04:38, Junio C Hamano wrote:
> 
> Using a quoted '- <<\EOT' delimiter for the outer test preserves $pid,
> $$, $TEST_RESULTS_DIR, and line continuations verbatim just like single
> quotes did, while letting the inner test_expect_success() body use
> single quotes so $TEST_RESULTS_DIR is expanded only once inside
> test_eval_inner_().
> 
> Does chainlint handle nested heredocs inside '- <<\EOT' properly?
> 

I suppose it does. For instance, with the following test body:

   test_expect_success 'subtest: EXPENSIVE lock of a dead holder is 
taken over' - <<\EOT
          write_sub_test_lib_test expensive-lock-dead <<-\EOF &&
          test_expect_success EXPENSIVE 'holds the lock' '
                  echo $$ >expect &&
                  test_cmp expect "$TEST_RESULTS_DIR/expensive.lock"
          '
          test_done
          # -- We lost the heredoc terminator EOF here --

          mkdir expensive-lock-dead/test-results &&
          pid=$(sh -c "echo \$\$") &&
          echo $pid >expensive-lock-dead/test-results/expensive.lock &&
          run_sub_test_lib_test expensive-lock-dead --long &&
          check_sub_test_lib_test_err expensive-lock-dead \
                  <<-\EOF_OUT 3<<-EOF_ERR &&
          > ok 1 - holds the lock
          > # passed all 1 test(s)
          > 1..1
          EOF_OUT
          > # removed stale EXPENSIVE lock left by PID $pid
          EOF_ERR
          test_path_is_missing 
expensive-lock-dead/test-results/expensive.lock
   EOT


... we get:

   # chainlint: ./t0000-basic.sh
   # chainlint: subtest: EXPENSIVE lock of a dead holder is taken over
   750 	write_sub_test_lib_test expensive-lock-dead <<-\EOF LINT: 
unclosed heredoc &&
   ...

-- 
Sivaraam

