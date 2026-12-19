Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700952;
	b=qc3scbKVWma/C7yUba40vct3chNir8Gznt3+tRA/Zfvx89tgiTPXUPDv4s0SSY6tOn77
	 QD+r3m7+/VL8MsGUaN0xa+nq4zj6dyai0IOUlAeJqAtVcfu7MiU+zQ6WZOIOAvRhAjEo3
	 ITz/LzDho4/BFSRU2CZ8PwxP3GnurysAkddFDwqpkn1rTB+uqYtJhttPSlnUZhSe0VPu+
	 AgEMT5UJBL9F2Lxu63T8R9SMK7bsM/3VqcfULby4z/K6uqMXAOzuE1sKea4lzwxYqluwE
	 RVaeYLEJT4bOtlYTWf4Y5zicNm8Caj4GJ412HkKdmooNxSIzHzkp+t3TFQGY8YEotBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700952;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=fvPBtV2eTsGs6rG8oaaxBbOvbcYlt6jT6XIsE1nMCnU=;
	b=Ob6RjVbcKjgHnU2p/LeCZ5QBgp3OJgUfZ98thbu7uM2Kf20quwSWYPtiFcgzc79DrB9D
	 tpbN2sK97Mz6xHFhmgK//I2HdlIEmCdniYoMEtuer1RyNw/1zpLLkfYZns8XcK8PyVF9Q
	 wA57D2qO8s41Sffkv1qaHC6wdlVgAY5+LNOYMUrtpTwZT3T1EvPuNOTtECVAxDeU0z/4T
	 /oFjgUwQ/dhERRvAp0u4OBKxUTjKV1aMjMxT2Puyzo+8EkdK9vDSKbhRTu/cSaP7iwfJp
	 38uMGavyI1FLE6XiKoOODPUIoX4pGuVDiBNbA4Cp3WgvgsEMutuYTFxojbWtJHt7NPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Kdr1zfSu;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0721D606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 17:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0721D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Kdr1zfSu
DKIM2-Signature:  i=1; m=1; t=1797700948;
 mf=PGwucy5yQHdlYi5kZT4=;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:EbtiYmt91XxFz5dES2+mc1p9zAmm
   k2puEqSdAW+3owsiG/mpQfc7KeaCYS29ka7mfEzWj96H2ncCKpUNAqtRVA7sH9lFFRlDVarDWgp
   CRD3stw9OuYsh4vG+7LMwRPjSwK+Ql7Dd8vuPInYl9bizOETRLO5FCsEMpMsYWiMmqtKbk78god
   Rp7ec4HnLhcTSHB/0LSAtt4Z2EnZ5kdmDMWZ3IIA6xB2NEcphsZWXULrANGNbO4xf4yd9vfRzym
   1J5vb88axq+9UTtPXVByiDfYh/ksEOGB1pnM8b429r5qO0EQvvSL8NfH9n4fbsky5HzCTD9HP+J
   2jSlhy98xL8INw==;
Message-Instance:  m=1;
 h=sha256:
   KAW65PoGAN0xJxKN8TeXhbPmSxEJSh2iE9u6SOXFDaE=:
   zhI439rOcXysJa/z/e29X5bZLUNouLKz+tPKx23NPs0=,
  sha512:
   YmCCONj5o5bP0gwmDYx9HxpqsspjZBpaO2UYTa/GwDIH0oP3m4oSgKm3fz0xG1zECj8Pi+a1pKuOXlXIQuuT5Q==:
   FWhgupzzk/RO79QkZFU7kqWsSp6bgMbULxdDo+gsxYPGnsFJjGtEZfrwdiRH7rg2v9TJ4n67wkigp04/GrvMMg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797700948; x=1798305748; i=l.s.r@web.de;
	bh=fvPBtV2eTsGs6rG8oaaxBbOvbcYlt6jT6XIsE1nMCnU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Kdr1zfSuOILktOjHglpbm9Eg5qBtF29tFtX7muKs8PhY1C97AAH0UoFTRnUOJL62
	 KSHkxH7KiVTNJ/y10lU4eDrFtwmv7L1AtPQkXPTcJh0SvE+mWBixJ7UZzafSIHGBF
	 A4sQvrqzAf19zupsUQT792eTGqJu2yZHa38chgwJeOFCm5MTnrpnCNAvJJ/TRuVOi
	 VyJMlFTWh0hc0l4LwSskdnJHdVa5QA/cLymG+bDxp+qadynGtt9S0m9pq+m1iZZXm
	 e8OZdgYbgMHWd2yQuJ8axSvO1r/dsE4i4GA62uyvNCMsW14Zc3koLdmsnFvk1h5kH
	 e/tu85gvupB/osNlHg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1M7Nmo-1xkRFQ2RNk-006kZG; Sat, 19
 Dec 2026 18:22:28 +0100
Message-ID: <3f607ebc-1097-487b-be8e-39e4833feeee@web.de>
Date: Sat, 19 Dec 2026 18:22:28 +0100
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
Subject: Re: [PATCH] archive: separate --no-add-file and --no-add-virtual-file
To: Patrick Steinhardt <ps@pks.im>
Cc: Git List <git@vger.kernel.org>
References: <25761d5e-b8ac-404b-9c50-763595c17522@web.de>
 <ayP-UZy8JfErKHVb@pks.im>
Content-Language: en-US
From: =?UTF-8?Q?Ren=C3=A9_Scharfe?= <l.s.r@web.de>
In-Reply-To: <ayP-UZy8JfErKHVb@pks.im>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:HVVzExw5eRvgITNtcwnzShu0qgvk7vP8ArEikgvGA0Ah3ZwXVUZ
 RIwjgkt8uoL1wTwvzGbZ5q2QunmekNqIqn5U64aoqCxHo2Lw1oqY26ZpbcJr9fVu6Cnby2l
 ko6+0iWIEomHlIORjXh/J1K8L4jaY7gAKzumv0t2QOwppxf59fDNliZYNR88Mg5evq+c8hT
 wdtJ3hcEOlNbAAeMMK3uA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:VrjaBsA7wOY=;5VK7g2582fhlWkwr1PBw/LNCEEu
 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

On 12/17/26 4:22 PM, Patrick Steinhardt wrote:
> On Sun, Nov 22, 2026 at 12:59:40PM +0100, Ren=C3=A9 Scharfe wrote:
>> The options --add-file and --add-virtual-file of git archive add
>> different types of files.
>=20
> Right. I had to look this up because the commit message didn't mention
> it, but it seems like "--add-file=3D" adds an untracked file that exists
> in the filesystem, whereas "--add-virtual-file=3D" adds a file at a
> specific path with the provided string.
>=20
>> They register them in the same string-list
>> variable though.  Their negative forms clear the whole shared list,
>> which is surprising.  Make them remove only the entries added by their
>> respective positive form instead.
>=20
> So the issue is that "git archive --add-virtual-file=3Dfoo:bar
> --add-file=3Dbaz --no-add-file" would also clear "foo:bar"? That's indee=
d
> not the most straight-forward behaviour.
>=20
> Taking a step back though, isn't it already surprising that
> "--no-add-file" and "--no-add-virtual-file" even work at all? That
> behaviour certainly doesn't seem to be documented anywhere, so maybe a
> simpler fix would be to disallow the negative form altogether?
> > We do have a handful of tests exercising the current behaviour, but th=
at
> may not be good enough of a reason by itself.

Taking away the negative forms would be very simple indeed.  Most long
options of builtins have a negative form, though, documented in their
usage:

   $ for cmd in $(git --list-cmds=3Dbuiltins); do git $cmd -h 2>&1; done |
     awk '
        /^    (-., )?--/ {long++}
        /^    (-., )?--(no-|\[no-])/ {negative++}
        END {print negative / long}'
     0.745321

Are the negative forms of these particular options useful?  People who
don't want to add files could simply remove --add-file from their
command instead of appending --no-add-file.  It would be harder for
aliases, but who'd build an alias of git archive that includes a
boilerplate file which the person then sometimes wants to omit?

Still, I'd rather keep the negative forms for broader consistency and
to keep supporting admittedly odd and probably unreal use cases.

>> diff --git a/string-list.c b/string-list.c
>> index d260b873c8..b469ba9576 100644
>> --- a/string-list.c
>> +++ b/string-list.c
>> @@ -151,6 +151,24 @@ void filter_string_list(struct string_list *list, =
int free_util,
>>  	list->nr =3D dst;
>>  }
>> =20
>> +void filter_string_list_func(struct string_list *list,
>> +			     string_list_clear_func_t clearfunc,
>> +			     string_list_each_func_t want, void *cb_data)
>> +{
>> +	size_t dst =3D 0;
>> +	for (size_t src =3D 0; src < list->nr; src++) {
>> +		if (want(&list->items[src], cb_data)) {
>> +			list->items[dst++] =3D list->items[src];
>> +		} else {
>> +			clearfunc(list->items[src].util,
>> +				  list->items[src].string);
>> +			if (list->strdup_strings)
>> +				free(list->items[src].string);
>=20
> Should we also zero out `list->items[src]` so that it doesn't retain the
> dangling pointer?

We could do that after the loop, when we know how many items remain.  We
don't zero out uninitialized items on growth either, though.  It's
unnecessary as long as only the first ->nr items are accessed.

>> diff --git a/string-list.h b/string-list.h
>> index b86ee7c099..b08282b78f 100644
>> --- a/string-list.h
>> +++ b/string-list.h
>> @@ -134,6 +134,16 @@ typedef void (*string_list_clear_func_t)(void *p, =
const char *str);
>>  /** Call a custom clear function on each util pointer */
>>  void string_list_clear_func(struct string_list *list, string_list_clea=
r_func_t clearfunc);
>> =20
>> +/**
>> + * Apply `want` to each item in `list`, retaining only the ones for wh=
ich
>> + * the function returns true.  Call `clearfunc` on the util members of
>> + * any items that have to be deleted.  Preserve the order of the items
>> + * that are retained.
>> + */
>> +void filter_string_list_func(struct string_list *list,
>> +			     string_list_clear_func_t clearfunc,
>> +			     string_list_each_func_t want, void *cb_data);
>> +
>=20
> Given our naming best practices, this should probably be called
> `string_list_filter_func()` instead. I know that the other function that
> doesn't take a function is misnamed, too. But I think we should not make
> the situation worse.
OK.  Then filter_string_list() should be renamed as well.

Ren=C3=A9

