Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855735;
	b=nU9XJMbypFrRzlM0icgPZi5AO/VSkintpHOvSfgN/vliA+c1zn4qtPpkh2c+oeE3/Zgd
	 Z2i8GBROb1QiYn5VsH9zFhRFobGvYgJ8nwEopWErj90L3yIBHDsTQ0nJEAEjn+1NrPY9X
	 WsENsBnhsMMhR742PDvEzpfzfq1Obzjd+zPy3GlMg9dKaXlUqSB67U1AO5t2bFl2JFfQQ
	 Ub7+jgwkwheUKk0itZaOsphxc8HiTtROrxyNIKP5aFTIo6cjlvteUJreq+RkI6BIfqKmf
	 oA/zrESDv3zhPdCUwb9SOqwvgj69kmRbkmobZXpGdq2AWQkFyPhLW5v11N5DNoHhICg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XegKAX5jSMFaggC5guDTB3GpftRBaNlPGcksGnMm+F0=;
	b=DhD32i347HNZjeJVo1eucDCtc9WfkXZFth9QsaK6eh+pUXIzZo/eowvtCgYEZmyWv1Z6
	 8z6vfhrgX8UJXbdpW88RKYk5B3baO4KGJu6aT1fdOFPOW/VrPHEmRBmsD17FAGTUfGy2i
	 k/yZc6cQcAz5CsF7T/jLjEZo2EtbRe6/ZCKKxflp1t/NRunPR+/VswGZsYsxhly+2nPmg
	 KGOdjNHZCsW6GGnoEx7ecDgk8xnNyp5uZ6ifO49snhBKWyDn0Zq1Um+zOo209Z+eUTYy4
	 OyM1NgwQ5Aebc60c6hCoj+kc+91R20eR0aKJvlGZJDZdO2H3Inv1MACv5sCBCZF//lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xm6+17l1;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB9C606A31A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 22:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xm6+17l1
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-862df509ccbso892405a34.2
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 14:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855734; x=1797460534; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XegKAX5jSMFaggC5guDTB3GpftRBaNlPGcksGnMm+F0=;
        b=xm6+17l1nF4iTLa4xgCbZjx7DCoCheeHfu97SHzBqWBieKv4xUcJ9scqyNo4HcNlLk
         JLtLQt5d+/5Luo50ZyUAJ58KgDfLcMP0cW7AbuDCvhjdya5XZ7bHyw8DyXRJkmjvtSKB
         sH9CBseEp9SfWsfDxXJXu7xUogLOaU7DeYwApOH2dX1CPQXWGJ9lc5nHREM8RV+ob2tX
         bDNwG9IMCSFizov082AZEwv+L06XJEJxY3628AYiP54/ESDDAeam8jWn0pJ8t89iN60l
         bwlW06KNhLwS4v0tHwgyiOwsbsy6DfJ3j7qk+owIYwlbs5r3G4uNM4r6jd33DOypJQSy
         Mi/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855734; x=1797460534;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XegKAX5jSMFaggC5guDTB3GpftRBaNlPGcksGnMm+F0=;
        b=z+IHo2gnNQjgBAQtyYbhWgj/UweFbfP7rllukohF1ZVGxT0Ftb9SD40bz6XeRSgAAK
         +WnQhgsNvAvZw7A+GX6jgS1zKZNXBWfXxb/ZoiIXFOfdZ4ZMjU4KkJXit8Uq1s17B8eL
         viWZUwkvBjT+YaJPpHhalgbbAU5ycxZfRXh1BuJwMOtdG0Ice6UjZBEqCnaF5tSOE4w5
         QtcgW7wNFkXEEigYZmPsRLnFXhLOtC1Rg7PgTrDYCX40yB36sPvZWr9wtUxawhitAbKh
         6pwAtghodzyyD8Vxl2ScHH6IdrO7iU8576sen7QH7GzWrc6qOXpGNk5npP9iEL9sczfq
         MG0g==
X-Gm-Message-State: AB4q+uF5sEWb2+XG7ufGOUR+M3whd1b+eiWFifPxQkJSEVCmKxyBjgrH
	/NkPqS4E0/r9pvLNT4PpF9KKrBxTqC3olWL6nh2Z9zFY3LqrQrttcFrnqtP4iQ==
X-Gm-Gg: AZFdTZfT5lhnLjhMpdM0znHpfFbt0Yqa5j7qrc890LuzBKV6lwAER4Q8tv27lINnqYj
	MhRJSZNu6GGadFU84247DjwIZGn6v6+eY/dIYXcLFP2QwGCzEVkVTYJyn+h7vHSrWOHYtNjGI2R
	CwmOW1aV3scBDWI/wVBrDNeex2lp2wYjCwK1IkClK9sGY2XjROF6E6jE9G3sGf+URjOz2IkTCfd
	iI7SeYqJBCXYQ48PBK9uFKfnp1AGpk1VM+h2chiy321NvnTIBU5VZjG8FoHRF8IZKKuW/soMyxN
	CIzwxkkteM/9DkIDKwX9ymN8hz49kGilJbIesdRJwtUg9f2eKqMyooMXcJtxxxXHwciR60VKYBz
	2ndggiNPZjwCjxW48bdTGRLRuHWvCZDlgybPBvuQdbPFTeBfU1+iglSpkzMi+86Tpj5D18J7M9b
	vSkSg2Spg7R+JcZV9dbPxBrAWhvYrTYed3/pMrDrviuRT4RRhzuPaIXyKamCZ0o3/TWmLXDwjwg
	+9+UeNAXovpjGvLCrDCjKT41ZvAYvAYxo9v5uX3ZE5/C92/QUn1yTIFaEdc3qqOBjDG13EssbxU
	ysiBh69O4He2zOoFAlFJFRP6BbSyTlXFQM4Lla+URmL1s4mB4LUJ91S0JdNx/rI/f7BgQ+Puag=
	=
X-Received: by 2002:a05:6808:10cc:b0:532:d9f5:1de6 with SMTP id 5614622812f47-57f93f82bb0mr3233227b6e.65.1796855733782;
        Wed, 09 Dec 2026 14:35:33 -0800 (PST)
Received: from localhost ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960d276csm2548485b6e.17.2026.12.09.14.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:35:33 -0800 (PST)
Date: Wed, 9 Dec 2026 16:35:31 -0600
From: Justin Tobler <jltobler@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v4 0/9] Introduce pluggable commit graphs (pt.1)
Message-ID: <axnXbeuzPYno3OZj@denethor>
References: <20261116-pks-odb-pluggable-commit-graphs-v1-0-a83fc1ff0808@pks.im>
 <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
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
In-Reply-To: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>

On 26/12/09 01:04PM, Patrick Steinhardt wrote:
> Changes in v4:
>   - Document `graph_read_expect ()` helper function.
>   - Link to v3: https://patch.msgid.link/20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im

Per the range-diff, this version of the series looks good to me. Thanks.

-Justin
