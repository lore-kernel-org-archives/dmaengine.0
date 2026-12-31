Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798736647;
	b=WB/2oYuBY0RUJK6d9Fd9wUHJPWxnrachtLIWFG2/Pr/xDY5W22be/f9zXxw7udBnPjDW
	 Ugw4SBv2H2Fq6QZufvYSnjKyK/InQhxFJCHB9yOsZ77SEql3zOgqveov5l85F0mSYFlOu
	 +uhQ3odNda4Y/EFXkB6LdIvqKCCVJ1bT3cCijElsYK2HB+OWTppnWEvhlzdq/Z7fWEPyy
	 UUsrvzKCS7NxQ/R2KC44nVFC0+bAIfiXh4nEB8kWy38MTFzC4NiuE9mtmDh9S+tM90Jyj
	 +A6M3L6FUpGXg0K8+5q4nFPuaLirljvIuvXWwNrP4dAyKWL1s2ejguu7WG95LN7uLNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=s6sySLWIMj9Te7qvj22U+7Hc0Bzd0wLZV8LVieXf4Fo=;
	b=mJ5nw9Rc/46ayPYbussJZTd3nmsacLziBq/8fJt6ouMnM4TsePM1MwZxBtpnkuWWiqwX
	 WTm35Qi1UsWKowLzZ8mWHq+49fa2CNjLWhBK1Y8TPw8jCeBLeK+Aorx2uJW004t9eEU15
	 fzuB8fQAeP/JXFBDEdwQvJ44cUg2VOhovgFe3PV+Ye2MWWZexurxdvTvq/OkCwFTZHeQu
	 hCcP9NpQ+TDBzRjgjBytCFNWIGjLHg+W0xxK1HIg9cBjPsVNdeTq+ta6sSdAkK7fjwY9g
	 9Pl2iO2hQZAiAnTbZfDfVqaCdcCWUUdIAifL3GqtB0Q3Ps0YOJ3I8l4M5/LxG1jeULA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pesrYuSk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2D4606A683
	for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 17:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD2D4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pesrYuSk
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9a390d301abso1732157241.2
        for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 09:04:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798736646; cv=none;
        d=google.com; s=arc-20260327;
        b=jK8qhpyunpQMeJqbdW056nEuyy5HYMo0C23gFO2ghM8oQcVJJ8ElbxXJUWSFU2KtTy
         ootRlPBV6wZYOE4JiQ6cXo9GyZK4eVn9rp2Q3PmwYBE48OLvO84tSQ1WdQMKe446+Rdp
         tb1EK2S7KFr3zi1NKwi1FOzukhW/p4f8+Ot+ky9SaNiqroNtbFF0xcjz++Jqq96MJ2lS
         kHU3T1urilDoh1VFonbpuaB6uPtp00s+cL5Od6eW2REtAzqc3B+Ax0iJQOulnoQJ6P25
         zrKpinbVZk0seXO9ziT1azUb1trGiee0lQuSuKt5XG+bX1hhQU3DMFTvoJflQCm1e5vH
         ZCeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s6sySLWIMj9Te7qvj22U+7Hc0Bzd0wLZV8LVieXf4Fo=;
        fh=3MYT/CeJUVXF2eItmtXjRU2XAesW4UirQMFDNw7epTo=;
        b=aVF1SloYOz2BKDo4P+lAS+1TUSprGnSS0kt4DJ9gFufuCfMjQGOhAxzD55xYnqe2tv
         NvroBPwtQVCI8ULC/qVk6f2Ynl5pjJHTBwXDgP0ivrbfq8asteUvG85+br/m0L1i5lVL
         ruO7MvdLv7Hr2TyDdHdu1P8zHwT7YKJR35Iw14FH8KGyVff+gFbszvK7A1oyjVzh7XuG
         O6g82/1HWEBK0IwYYtJ1spDEWLev4/uaqV4h8WGiIOZp2QLSX3UUfJepr8fx8O9dEsed
         T2HV0FI+JV58MjVSpkI6sWFvHkbZ3IpqGzBuX9hzH2GT1cblgvLmmO9R00j33FnELuX3
         eb3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736646; x=1799341446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s6sySLWIMj9Te7qvj22U+7Hc0Bzd0wLZV8LVieXf4Fo=;
        b=pesrYuSkYgw1+nbQzMgJ8tVz3mv2vw8PNYCSzgpfGm1ywFCrGd/8/mJxZdSbrNdIea
         0Th5k6WSqLRyGq0Cn0Pdo3q9FlCXBfoSqAd0UbBQkCvc2yK1HTLPCWs77TfutTBs3QSr
         U6ggC5X40V4xRWsYAJVe2LaQwvVpbY4FTCpsWrIpHX1tuZDOhiJcQEbpQJdaFMxMF4mA
         OXFvJTaMTHFaSQUeiKfshhLehy7uej+C81KkFbShJTxZVdoKbwPMJIyW3dy4CujeP9wS
         3NP5VFrbeMDWPVyEmyeQhs4KrH1HYTebCEPvp7KX2sgk/ZN+4+hg7jchH1igivLsmJPj
         h2LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736646; x=1799341446;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s6sySLWIMj9Te7qvj22U+7Hc0Bzd0wLZV8LVieXf4Fo=;
        b=HMYRlDjFEFxkG6Ps/D6PxATXIWxWc8maZgbeMly7+uCqCsGGWSpTy86KyfgQVSTdDO
         +Tv/iRFYKgQySl3OVH70BxPBZV/4Q+/ycoSmcqVxnwlZq/dkjKF10Vra0jaOD4dJI/CN
         XWsoX7itVgWnEWOm4fPkVnh0DN1uAytCp37rwgFUnOJ2wfvwm6fmhaS0ebTRtC6r++6i
         KrPOpdxoEPcmyp0488HUUBpwh1v4ndmwuvBTZ1SQIkg46VLsAgQT0EJDT0e4sEvy9DTx
         2s20/7HjOMTdRXEpI5CkUcmncnx/XVEdYT0cB3KYw1SkTtOiNoxQX9AzzWk89bbveAOv
         06GA==
X-Gm-Message-State: AB4q+uHpyGHS3n0ZJqpCI2p2DzKSzFqTjqjFnGK6F309c1/IKoiWSxua
	5SzX6G2O2hg2rnpnK4TfGmwRg723VC09+CnH6jVnUj5hpw1LttB9IajtJE97vdLT/i26zbpnjnJ
	9PRXWKZVcMwbGY/Qz9Ac2Tosh6KtkpHg=
X-Gm-Gg: AZFdTZfPUhDrrdmZIwRqKr3GT5emWPBJIl2OR5akNSZOgahajyvVq6Mnp+DvNUsKtNV
	OYXlX6/VtkCF1cDXqMcW634Akswkck6q4SNlme+s4PwY7bk6jNrqqecpAKwTx0bJ3kJ3yYTMvID
	s2Yb1vJObEMqz9wTWPRQpH5psdBUtaoDwT80o0gaMrG0DrhEHhgYEXOMP8TE0dBjtKe+yCqQvpv
	TTm3TLAiWc9WqDdJ3NEPYa12rF6EgGNSQTzkuwub91PfEYp7KVtRXYjtru6KkgFeMU5aizsrg0v
	mpvGRQEefHSQ+bWY61BVVAxp8fe45jwx2Y8Dc/bLHhJS6iTWkfH4bARoTku7QZ/dSliGEs6mLp8
	OK44XVElcVG25woG7JCyIq0bJrhN0F+vpLPLlCmSYhRkO7TOvJxRq32TcOk3nk++SJ9b8/7gV52
	QEjT0P9c8G6b0zN6Nj11s3MSr1WjndOrGjN5NA6hdZVuZSc44hbl/Z0X8Pjg1OeKmpkkPDShiE5
	2WQzOvoJlZBqfgLdgGpIN5B6SDyrs6unQUYqr21sDkxjEcJWNxi
X-Received: by 2002:a05:6102:2b82:b0:7a2:7ccd:280d with SMTP id
 ada2fe7eead31-7ddbff8d27dmr7962238137.8.1798736645702; Thu, 31 Dec 2026
 09:04:05 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
 <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-1-3f2a538ef0fa@gmail.com> <sashiko-outbox-294097@kernel.org>
In-Reply-To: <sashiko-outbox-294097@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 10:03:53 -0700
X-Gm-Features: Aa3M54qBKRMtSVczVGIRPAPzFhBLa9TlD9dD16DREtvXrpSAZc8aTiWM6lEBK5o
Message-ID: <CADvTj4pZJqmPxVxLBR9PMYAUwA=tLvdpAKxLcCAe436c6ANMig@mail.gmail.com>
Subject: Re: [PATCH v7 1/8] dmaengine: virt-dma: share callback-safe
 descriptor retirement
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, 
	Frank.Li@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 9:29=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dmaengine: virt-dma: new terminate helper leaks prepared
>   descriptors
> --
>
> commit 3917e90cec7de32cf35f91b67f729ca38498dd90
> Author: James Hilliard <james.hilliard1@gmail.com>
>
> dmaengine: virt-dma: share callback-safe descriptor retirement
>
> This commit adds vchan_terminate_engine_owned_descriptors() to clear
> vc->cyclic and collect submitted, issued, and completed descriptors for
> reclamation while leaving desc_allocated and desc_terminated untouched.
>
> > diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
> > index abf2ae737c30c..41d7ab557f5ce 100644
> > --- a/drivers/dma/virt-dma.h
> > +++ b/drivers/dma/virt-dma.h
> > @@ -163,6 +163,32 @@ static inline void vchan_terminate_vdesc(struct vi=
rt_dma_desc *vd)
> >               vc->cyclic =3D NULL;
> >  }
> >
> > +/**
> > + * vchan_terminate_engine_owned_descriptors - retire work until callba=
cks drain
> > + * @vc: virtual channel to terminate
> > + * @head: receives descriptors which can be freed immediately
> > + *
> > + * The caller must hold vc.lock and prevent further callback publicati=
on.
> > + * Before calling, detach any descriptors still needed by callbacks an=
d retain
> > + * them with vchan_terminate_vdesc(). They stay on desc_terminated unt=
il
> > + * vchan_synchronize() drains callbacks.
> > + *
> > + * Clear any pending cyclic callback and move submitted, issued and co=
mpleted
> > + * descriptors to @head. The caller may free @head after dropping vc.l=
ock.
> > + * Prepared descriptors remain available for submission. The completio=
n tasklet
> > + * owns descriptors it already detached.
> > + */
> > +static inline void vchan_terminate_engine_owned_descriptors(struct vir=
t_dma_chan *vc,
> > +             struct list_head *head)
> > +{
> > +     lockdep_assert_held(&vc->lock);
> > +
> > +     vc->cyclic =3D NULL;
> > +     list_splice_tail_init(&vc->desc_submitted, head);
> > +     list_splice_tail_init(&vc->desc_issued, head);
> > +     list_splice_tail_init(&vc->desc_completed, head);
> > +}
>
> [Severity: Medium]
> Can omitting vc->desc_allocated leak prepared, unsubmitted non-reusable
> descriptors?

Keeping desc_allocated is intentional and follows Frank's earlier
review [0]. Before submission, the descriptor belongs to the consumer.
Terminating previously submitted work must not invalidate a prepared
descriptor that the consumer still intends to submit.

DMA_CTRL_REUSE does not identify whether an unsubmitted descriptor has
been abandoned, so freeing every non-reusable descriptor on that list
would also free descriptors still held by the consumer.

> dmaengine_desc_free() returns -EPERM unless DMA_CTRL_REUSE is set, so
> clients rely on channel termination to free abandoned non-reusable
> descriptors.  For example, sun6i_spi_prepare_dma() calls
> dmaengine_terminate_sync() on host->dma_rx if txdesc preparation fails.
>
> Leaving vc->desc_allocated untouched strands those descriptors until
> channel release.

Channel resource cleanup still collects desc_allocated through
vchan_free_chan_resources(). This helper deliberately separates that
cleanup from termination of engine-owned work.

The dmaengine_desc_free() restriction is real. The sun6i SPI example
raises a separate question about disposing of abandoned, unsubmitted
descriptors, but does not justify reclaiming all consumer-owned
descriptors during termination. This series does not change
sun6i_dma_terminate_all().

[0] https://lore.kernel.org/r/av8mu_ZFxNKSgFTK@SMW015318/

> Splicing vc->desc_allocated onto head lets
> vchan_dma_desc_free_list() -> vchan_vdesc_fini() free non-reusable
> descriptors while returning DMA_CTRL_REUSE ones to vc->desc_allocated.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-submit-s=
un4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com?part=3D1
