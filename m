Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796758937;
	b=brob1t5g6wrQ8wJMMwCz7/qz0H+QKLBxXpVmuPKhp1vtzE/CVtpZAk347K2OFvkrihVE
	 8oB8PaqyaLnZmFo9/msmHqdE3VZfGKnYA/yvGLD9eZU7l3p6Z9KStkj2C3IlRe332j2K6
	 r5A+fEIjZtc2eCIcl8L4kP8RvU5ELDdYu7FWKBNxkVUwpBWCiNVumh9MgXT3ICP2lUCFz
	 10hlfsOSZRL2ZM51zu9FUOnqv/HKQJmj23cizhED+3ACCf7RU8u8/4gQ/yULLxwxQ/4OI
	 6cWUaPJpcDAgXDHP6V31yora3q5z3voiv7Eb3oK2JjFtZ4Ays6W2BV43pUj7lPBKJVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q8UWdm/5wQbsBnfwUPx5T8xeLtcmAGQM8U69T8xkLWI=;
	b=ISugKyINXBL1y+7dN+fCo81V6/dO1h1xx2yIwsA2jC+hlzbbdEp55lStCGjN1K7ofeMB
	 SPKWDdYESmOfltGX2jiHLktBfiF9W5NK9SkW1qd9kcDW601s2nFihJKC1owGz6d/mV+5n
	 UqyTnH0UPDtRqZ8vJfK4zlrv0bBtZHM5vnVP2PrQxD22nGQjZrU4ra8K7Xs6ua86565if
	 oFb9lb5hHcmRQrRr/a2kKA3C1J31LqQhlvGwCntYVpnQLy1DkRbfjk1X9vBVJqQw9oHMI
	 3Kx4KbMXb/lZi1dlOtM9tFcxGpscjmj7kGQnKR0EIqag2lGojoIIIckVhMjZMkTiifg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwZ5L+GN;
	arc=fail smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3244606A32F
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 19:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3244606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwZ5L+GN
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2303459a12.0
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 11:42:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796758935; cv=none;
        d=google.com; s=arc-20260327;
        b=hKOTxGpDw2RWtDRrTHSdjDpDyfFdI30/rfvVl+4Utykn0da6y28O7EajpmXs5TA9+y
         FKpTumjcH/u3H1B6KXVooNpGz/2YcJh1ztNg8EzfLOKPyOuXX3SOrQd5ARGXW+xNqiOS
         GzQcflheMRT5xlVGUS6/EAgTKN0LTDqnML6IOE3rfXMMwZdPVFiM42roslp//Y4Dvf9L
         Li7Wo+/Wyy2DvnV4S5H20o7UHQND8X3DA5mHKvU45bHCOHHUOcFaQqHuQ5i8xEVTpa0p
         7Dbj17bdWseOOAniNIp479+sbvABCGeLlK0nL0CxBtC6RFcUgfpdV0BegB5JtgMcDW3z
         gTkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q8UWdm/5wQbsBnfwUPx5T8xeLtcmAGQM8U69T8xkLWI=;
        fh=eL9heSFVLgJfXOLRIhgijo8FMZjg0jMVL2As0hKdBRo=;
        b=mflv0OVTIL1zWLpdCuPTtHLOnXrp4el7ouY1D1AAw7iJJtyMOcIJoo1/undYYaTn7m
         1fAIXoAeLyfltylufH5z+5Y07v++glVuM73JSuZPtdWuW1JZZcBrpt8/a+OpHWcHeFdD
         JxSdlPnXh5UXzk8g7pUilEmS7NObtDcEIe+ZCKu6J7eePv7edCnmoae6bpjco8OBGa+0
         b55GIkGG2Titk0wtmQcQreYjdbqT3wK0Fu1U/8TdTuL28apwgNsuaBZlK+gWDgjMM3TJ
         AkXTGfrZsGItaeMPnmTozqvVyBXA5nk3NkIA0x8nQBHvTG7CiRzWjichCCmryY8l1Qfz
         C/aw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758935; x=1797363735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q8UWdm/5wQbsBnfwUPx5T8xeLtcmAGQM8U69T8xkLWI=;
        b=LwZ5L+GNWFhO28eTMayYww3GtBJjlWlShfkmbynU/ZaMnNoL4n/PSRzUdu6rS2eOxd
         EUAdXLyz5h6EAxCmBw6WdY1sEuKs6jVxM06P8Glw2p0dxQT7TqrUv4SSLPDrdPDtKOUV
         9K0Y7JtnnZ+n9OYCs+0gT4rbXWJR/S4VSATG62zu5s+6hUr5T/CZpqP3bbbpAeBiUAEn
         l0x9OPK+mnHowxqVaHzwH+zSTM+jwVpS4wdA89oNkKLm1SQoNQe/0Q+bQHkMgJTgf4Du
         BS+UaN5x7a8cAFIOaLwT/MHpKBIfXtLanV8mLQLFESAYC1v2FQnjWb69gefgMZjJj/QA
         SYCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758935; x=1797363735;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8UWdm/5wQbsBnfwUPx5T8xeLtcmAGQM8U69T8xkLWI=;
        b=XaV20JFqZZgxdArEwfDeYqnLBxF8r5RhViRgDv0mzZoDDoxKVd8sG61qtTjlTJbMtt
         5pPaoEcKdp/fSKcpT0OoPDnt+PwzmchmpCAbPG73iSzc2MZXXM+B9BqkEj4F3T6ysTLj
         8Vrh3NmOVmFPwbplXtHBg2qKMOhgukffnAdVTkoPGwCfsARgqwvm91VTAqvm5J3kNzuO
         cZ9Aw3FzwXZ/oukfUQ/BXpMHZa0C+KauEgTNcFrv8mCPyGLzCWp5g+BvNv1Ki+5YSq1Q
         Wfo6HBb2Oz8RJTjEvmlAkEAr37twdX+y4RkVIrP/TbCeRwBvvOpdec+VY5J3Pb3u7LIW
         GJBw==
X-Forwarded-Encrypted: i=1; AL+hErHIoxnGXmgT2C4G2frkJPDX1v7K5kEA9DxC4/tOdyfFGPhLS8DV4m3EGNnlyN7rR2L2TlKDsqwxP8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8BfI3Z6tjfoV+WZi0dl+lZCixZZf+RJYGL0vEg6hfmD6AzG0F
	1epHgYDFUvjHjIWZV2CM+DKlqmP/BIcaWDbj6sM7RP3/urN1nCuiXij1vK7T6oUgag4HnF4JNwB
	AqFdklY9nS0+Mc89hh1f4iqQnCKP6HWU=
X-Gm-Gg: AZFdTZf4lCtqIU7/tFzrQmEmwPSBiL6c0RhbuFf21U5Pknn2oFYVTkjhqU1FoDn9T4I
	wSdaxbwhxVu0zaJii82dt0SOKGG3C2Gbzr5Buxkwg784NpsdBuDE5HT3uvss1W5DUm1dUxII6PF
	ApUyzc62p3GlyYFxmqK7wYHmBSOGvX2lCmLqyMSSUdHUBMnZCf1YPdA3QcUqsGWJjGLW0FgDaZP
	64NFaElGj2tpEkJjpEQAy0TSCxY5+IomYHNDpvED0EP7s7s6xhzilKohLSoB2R7cy/Pko01Grbu
	y0SoJ486BK8GV0gWymgqut+1SYQT4agCnkxTccbrAn4xFLJDvsjlcdWekM2hG2TB8zuT+PWSVfb
	Pk5jqSNjVCakmGeiUseRkH0664wxBVTOOrRIi9IGs1ct1+haEmXE+E6BDezc2pOH+ZGt54w==
X-Received: by 2002:a05:6402:e8b:b0:6bd:37e2:d068 with SMTP id
 4fb4d7f45d1cf-6be65de827fmr136258a12.8.1796758935010; Tue, 08 Dec 2026
 11:42:15 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <aYNHeqYYa9ixrksM@smile.fi.intel.com> <e7a0d992-ed5c-4435-b567-e0b873360a48@app.fastmail.com>
 <72c71247-8b54-4820-b25d-34f659e7f957@app.fastmail.com> <20260204153402.GR2275908@black.igk.intel.com>
 <0d13a547-5f4c-4d5b-83e2-3530469d36c1@app.fastmail.com> <20260205103129.GT2275908@black.igk.intel.com>
 <1654dd48-c86b-4756-82cf-d1fec5732d60@app.fastmail.com> <179648820320.14288.1822100622136732138@gmail.com>
 <axZ9L7RaWLgN6yt8@ashevche-desk.local> <179675379010.7778.4448134525128150564@gmail.com>
 <axhU0upicWj833pC@ashevche-desk.local>
In-Reply-To: <axhU0upicWj833pC@ashevche-desk.local>
From: Javier MV <javiermv@gmail.com>
Date: Tue, 8 Dec 2026 16:41:38 -0300
X-Gm-Features: Aa3M54pvfyVowm7g93H4h500mf_BlQIBUskvhG93WM6W18_Fzbip12QNXl2FV0o
Message-ID: <CAG6q6aXQvkFjXvVHjy6ZfNCBjqOWKzB6hOx8WD31AoBcqm5S5g@mail.gmail.com>
Subject: Re: [REGRESSION][BISECTED] Lenovo IdeaPad touchpad does not work when
 idma64 is present in initramfs
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: correctmost <cmlists@sent.com>, Mika Westerberg <mika.westerberg@linux.intel.com>, 
	dmaengine@vger.kernel.org, regressions@lists.linux.dev, vkoul@kernel.org, 
	linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

No problem
--
Javier MV


On Tue, Dec 8, 2026 at 4:04=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Tue, Dec 08, 2026 at 03:16:30PM -0300, Javier MV wrote:
> > On Mon, Dec 07, 2026 at 11:32:31AM +0200, Andy Shevchenko wrote:
> > > On Sat, Dec 05, 2026 at 01:30:03PM -0300, Javier MV wrote:
> > > > Two things I couldn't verify, in case someone knows or can find out=
:
> > > > whether the ITSS inverts IRQ 27, which would make the idle line rea=
d
> > > > as asserted, and whether the firmware routes pad 82 to the IO-APIC =
on
> > > > purpose.
> > >
> > > You can add apic=3Ddebug to the kernel command line and check the fla=
gs.
> >
> > Thanks, I did:
> >
> >   IOAPIC[0]: Preconfigured routing entry (2-27 -> IRQ 27 Level:1 Active=
Low:1)
> >
> > The IO-APIC treats a low line 27 as asserted. With RXINV =3D 0 on pad 8=
2
> > and the touchpad's line idle high, the line can only read as asserted
> > if the ITSS inverts it, so that step is consistent, even though I still
> > can't read the ITSS bit itself.
> >
> > > A missed one:
> > >
> > >  - Push OEM to fix the BIOS (unrealistic, I think)
> >
> > I gave it a try anyway. So far I know of three Lenovo product lines
> > with this storm on IRQ 27, each with its own BIOS:
> >
> >   - ThinkBook 14 G4 IAP (21DH), BIOS JFCN51WW, Alder Lake-P, FocalTech
> >   - IdeaPad Slim 5 16IRU9 (83FW), BIOS PFCN14WW, Raptor Lake, ELAN
> >     (correctmost's)
> >   - XiaoXin 14 IAH8 (83BF), BIOS LACN42WW, Alder Lake-P, ELAN
> >     (runzi.wang's report in this thread, 2026-06-27)
> >
> > The changelogs of the later releases (up to JFCN51WW, PFCN19WW and
> > LACN44WW) don't mention the touchpad, I2C or GPIO. I asked Lenovo on
> > their forum to clear GPIROUTIOXAPIC on the touchpad's interrupt pad,
> > and asked affected users to post their model and BIOS version there:
> >
> > https://forums.lenovo.com/t5/Other-Linux-Discussions/I2C-touchpad-fails=
-on-Linux-irq-27-nobody-cared/m-p/10056794
> >
> > runzi.wang reported that acpi_osi=3DLinux fixes it on the XiaoXin. On
> > the ThinkBook it changes nothing: pad 82 still reads 0x80100102 at boot
> > and IRQ 27 is still disabled.
> >
> > > >   - The same, limited by DMI to affected models, if a general chang=
e is
> > > >     too risky.
> > >
> > > Maybe. But it's already quite a long list of the machines and in some
> > > cases the IOxAPIC RTE is not #27.
> >
> > If Lenovo doesn't act, would a DMI quirk be acceptable as a stopgap? If
> > so, where would you want it, and what data per machine should I collect
> > from the people who report?
> >
> > One caveat on any fix in pinctrl-intel at probe time: on Arch-based
> > distributions pinctrl_tigerlake is a module loaded from disk. In my
> > failing boot it probed at 2.917 s and IRQ 27 was disabled at 2.980 s,
> > so the routing would be cleared only ~60 ms before the line is
> > disabled. It would only beat the storm reliably with the pinctrl driver
> > in the initramfs or built in.
>
> Hmm... This doesn't sound like a nice solution, but it might be the last =
resort.
> Nevertheless, I have one idea to test. Would you able to build a custom k=
ernel
> with some patches I cook and give a try in different scenarios?
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
