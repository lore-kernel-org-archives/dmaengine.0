Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181945;
	b=U6aQsHPnDlFSxanzSgiWMYYvVNEAXmkY0agGpLdiEKgIyHUwcHyV6wJvq3GyBTZYJuYJ
	 BUag8MKMdCyVzJaeIkgJjjWcGCgw5kh7yxFIuSBD53mWJ0nJmfmXszEgaRSPEEe5PJcHX
	 0zBMcyHg68BJjA20crVR/fhINb/Cyi1fv6AQ3vM6xPDtVSgMYVf3RPM9y6u0hqUpXaIz8
	 VLFP+QCXUpwQpS60Q2ZXRCCOXrR5TNrImaEcW9MjnpVLXp17e8z99N8/ByzFdHEUbTcAv
	 KFISKTtARrJLbgb9Pb/yWOnpdoCtxGPECGoEvIK/VQe+a5ZijuNjXS28+ucEkddqrMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181945;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=naeda6BCYiMa7boAZ6VPRbJAVRzhTkMJEfYC6RUsA+A=;
	b=eb4CH6EGM+Qsp2eOF4Va505DNxGiNb0+9aYzACU+CfOI8Q+gvgrPs3I1pCp9tN6zaulH
	 4gyNdINPF1WXGy80zOj4HJMr1HXyIyZRc32XpamNSLQUqHb6nn3qLAzNxtmgeOvGevyIX
	 ZsgkQ3ePW+476wlwkdQXQmLw8ySVwCaVRji7QYduHjIdsxDduquNQOtEzg2qxV3uw8zHA
	 15hwJJljbd4oTSlkybzJjnxtsx+/CcFPgVgAvOcy2kHue7UZTcLgaMAGfnhF043r6b/6i
	 6CGXChlIj9UZmotT8Je8MC9kxdMjqg5KPaiPL2u9DTobkjpXIYF9RTk8gbVHIJX3VqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Teg13x7Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C34606A31D
	for <dmaengine@vger.kernel.org>; Sun, 13 Dec 2026 17:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Teg13x7Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91DCB1F00936;
	Sun, 13 Dec 2026 17:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181944;
	bh=naeda6BCYiMa7boAZ6VPRbJAVRzhTkMJEfYC6RUsA+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Teg13x7YkawDwSYNAze1BsevlWHSbwiuZw2zN5sH3/39LzocZeMF+n7aBug5vJvQZ
	 os35UFSCM0LmAcfPPj3hzYHKEbzozRBPmWVGwXx+v+SOSIo0f6aQiggmSvmvQ4v6BP
	 akHPBydYsxS+o1sqAfOd2Z1m2k5SxGtBALYNkM2m1BRkVAhUB12wPK0azZlgE0un9j
	 342ZIhna+bdOO8eW3yWxXBqUKk/64MvGU5oBrVF0zSNgLgjGRzyAOQ69F7fdkJEhT5
	 YOzTtnb01+t6uInbmKezKUt7+M4wyk65AulPS2yD3NiRHN5FT8/H2SFfiPlnMB+ebx
	 pZiDHjZdN+siw==
Message-ID: <sashiko-outbox-267046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 9/9] dmaengine: dmatest: Avoid unsigned underflow in
 min_odd()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261213165545.3432049-10-lee@kernel.org>
References: <20261213165545.3432049-1-lee@kernel.org>
 <20261213165545.3432049-10-lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 17:12:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: dmatest: zero src->cnt abort returns stale -ENOMEM
  without log
--

commit 6d08ff94f9fac5482a19a7db876196b960d0d360
Author: Lee Jones <lee@kernel.org>

dmaengine: dmatest: Avoid unsigned underflow in min_odd()

This commit makes min_odd() return 0 when either input is zero instead of
underflowing to UINT_MAX, and aborts dmatest_func() when src->cnt is 0.

> diff --git a/drivers/dma/dmatest.c b/drivers/dma/dmatest.c
> index 2ae3469397f37..5f768bb9a29f4 100644
> --- a/drivers/dma/dmatest.c
> +++ b/drivers/dma/dmatest.c

[ ... ]

> @@ -650,6 +653,9 @@ static int dmatest_func(void *data)
>  	} else
>  		goto err_thread_type;
> =20
> +	if (!src->cnt)
> +		goto err_free_coefs;
> +
>  	/* Check if buffer count fits into map count variable (u8) */
>  	if ((src->cnt + dst->cnt) >=3D 255) {
>  		pr_err("too many buffers (%d of 255 supported)\n",

[Severity: Low]
Should this path set ret to -EINVAL and log an error before jumping to
err_free_coefs?  dmatest_func() initializes ret to -ENOMEM, so when
max_xor or dma_maxpq() is 0, the thread logs a summary and returns
-ENOMEM with no message explaining why it aborted.

On the DMA_PQ path, checking !src->cnt before allocating pq_coefs would
also avoid an unnecessary kmalloc()/kfree() pair when dma_maxpq() is 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213165545.3432=
049-1-lee@kernel.org?part=3D9
