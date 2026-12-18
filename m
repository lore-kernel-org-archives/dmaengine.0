Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797600906;
	b=L8lY8Zy35CQlAo6CXps86la+9lFelca9vQkCmtpVWBmCO/T9rXyWJIaJaS23uc8ET0Bt
	 /UBo+EdLtkUswJ8AokMrIFW8JPFfEPsp4uSPiYtkkUgw5suxh2SlsVjZ5IwQjewATMVTd
	 Y6IDbVE2qxN7Kdx/OEpGt96p3IrIUKuplvAV5xt4Lyfr0m8xini7uV+Ck08V7FN1hBj43
	 +6Ix38/5PnXjS4zEt9Er+0PCh0LL7+bt51u5NxURb78s2dOje4l/X2rsgUe18Pc4yJIhk
	 svJmCg6MRTv4KueiPD939AKkwMpBSTZEbuZlQgwx5nCmUi9k8N0elxKCBZrhuKhfUjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ipktPTe7rS3M5wLm8upBWQxDeM4JdwkHVwRGLnfva/U=;
	b=rkmZMuXpZCGbl+63gmhK/gKB02je8qtqmVfK7jd0UFwIelmQ4KFoSEhUBOr4EfW/hm2q
	 FG/u5gUk4FXZxK9zRS5TKWn177uaFfeCQ/vgeopUzy4mgEDv4NR4G3oAQ0Zb8EJnzKPe2
	 B0mSIfQ970u9kqSa1slcTCja4lGb89SdK1PfWZ8cCBAg3K1ChZlJ3okgsAqwk3R07s+mJ
	 hIHcfuZbg/H6fZVu3KFeMmwhZ+7VyonAlkJSV4+59OFJYj0sDVW5hr9mqYPVUw8lNa056
	 nAaoxW/YUdUQjKlQ76bYettrLzjaf/ZzN+X+KE7kGA6WimTSw8nREDpL316bt6yclNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnCxmIjR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A8C606A32E
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 13:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A8C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnCxmIjR
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4c5d8c7f326so719817b6e.1
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 05:35:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797600904; cv=none;
        d=google.com; s=arc-20260327;
        b=Wlfz9j0b8R+Odr8QTbwoYJee9/NU/X82Eo7D47bVWqye2fOIHSRN+AYpLmuwN3gRL0
         uUXlAF/LYnfg8VxfoHFZ9s0abRqjimt2sim31uIxHVmofYC1t3ARmYMuhwVKf5SqfqOr
         pN4YICQLH9jgoDUVk4Zk1xOPzPa6lb9kZ7sDK04jTo8Cu7E0DYpkcZS2wZZ/9W5nF35D
         ztsS+pAEyaomAbeNin2wcWlncgePRAvs803TG6GndlXB+l3kVA8phx3G0q2QyedVffIK
         u0WWFCaZuxWWsqU6ZBvAae8yfybi4XKEx+b1eeoZcOUsNzvJEjz4MRl6SeZCWAM6ln1P
         m66A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ipktPTe7rS3M5wLm8upBWQxDeM4JdwkHVwRGLnfva/U=;
        fh=LrM3G6RcmBZ425pLRY8E44TM1XcCb9gU9D3viVl1X8E=;
        b=JjCvMizN+wDJIxwDWi5OupTFfoZOJ2UrkA9zXcVjPNJtKb0bKEm5rTnyXareK2Yucq
         rVMzOnqU1V4ZybI+3DWKX+IlRZVd588Wl3h5/W06nuCLWHmL2HPTfFEP9W+6htCxYBho
         EcZqt7siVOo2S3HwUSUHHpXCgLhXV2BqOtuDaV/+4on6hDeo+wgiEdK1R97MjszfDuTM
         U2hGYmxMQJm09uXYHnfyqbfXEi3mnUdPyIrF9dLD/KKvy3Z42NiU0Kmhlok/wlHNftUt
         gksZTOVgmxPhpjPA6HCXHwzb1XkD8SZtWn6qHjBtjdVH/hlkwGvi7oZeX7rUSDwPdJEj
         u4Rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600904; x=1798205704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ipktPTe7rS3M5wLm8upBWQxDeM4JdwkHVwRGLnfva/U=;
        b=BnCxmIjRA1aSq36MEFr/rZ1Gvw0JsjIhRsB4aMAtqEiUNyfj0qFDytSnNGAyh5LerE
         kf+L9+/cLliGqX81jR+5qqBSYfeEKyTFD55EmsRDMk6GfYFB0dDrujym0bQD6fJFO90N
         YPydFgXafKJybccG6BiGp7b8ZWOCxjRtJZnpfy0TVRJa71qsS8UZENwUiyu+PJUGhOzX
         n0Z4k/UILN7u/DUDgt+nahrXZtsgq7qLvMofC7povmtDljtOFFeBFNO2XvaoZ5vaoSN9
         LDr7Wr0GHWSyHP7frxBWSWJ1zZhVKSgTNF/mJhEyIMintXchRH+Y0xMAoBw3u41pndBB
         YY3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600904; x=1798205704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ipktPTe7rS3M5wLm8upBWQxDeM4JdwkHVwRGLnfva/U=;
        b=eMvJpToSrGVQxtWvYKGHMeX0pShUomcgm+WnE8vEiNQzTQoMmCseEcHclbHeBi4LpM
         gi0HGX87OG+SDfZ0mi48js+Y/LXRMA9SVwgCe6RcpRboYPb4C2onhkJV79Ks4QBreqqH
         rRsWELQVHp2cj7+HjyxRMtemHMEQecT8lhWYIM+cKxqRn6olYSBa3cAkboy0l58q0ndK
         lJkhgdKPTl5SPKLHeme2ubHDEMKUgLkUoP6a3lpo1TBGIB1tSidM/g+LUXMSvC4Ht2SN
         V4isRULrSv1IhmCx0lPZVAtFKHq1unG5jkiEAbDcfnJUVl9/jZ9sQZzkIBb0EciyLjYR
         GgNA==
X-Gm-Message-State: AB4q+uEm26vJpsKQgZmApIBCRwUQ4roKgReJ1mu2cBZ5uLz1F12BniHR
	xNRavwIBdsGoWrWPmeo4dqWxiYVFaXSreKZBYksgdZbZSjYiTnu4Dwgz8hSL3tBwV736cHS9e92
	w6Y5m6NNqJjhWircosOW9+130VmWzQ5c=
X-Gm-Gg: AZFdTZcHOTCB5l/vu0NwPM7Ec6VhfAUxzQLLcmTdNynbQdHy3Aqg3VX2Dy0mG1p36Ha
	uWQwYekUO/f1pHncpdAZAbXyJxjFLiOetNwVWY3F0hiK+6VYlFgdZip14486TAG0mfnqJk5wiOI
	62AhsRa3+KQUYrsWvSH5zqm6Vwfvqc36aAVlWUikyRE+FaNQZr7kytcWdoOvAUe/UBfyMXFHE6A
	8sj1S3ib5BebixdLjnnii4aeIUPCtHw8rKJNf6p/ZhFZ8id9BFbNolLw0C7dgqjvKk/gMt4E6c6
	6Mu95SpoLxvezn+Lc3EcSeVyaT2jDe8iktDWZ6U2oJiNOl/S4JFtlPPG6ov67h5uAGdsf9L3MPp
	JXeUwLin2VhqrfFfEIcYdokQ+xk7UVzvCSqjMQIx7PApicsmiBOnSWWHunA9DYSQhqb8PnBlljH
	wO8ruBu5iKgBnE495CmRNea5M=
X-Received: by 2002:a05:6808:5086:b0:571:76cb:b4d2 with SMTP id
 5614622812f47-58272131890mr3742274b6e.38.1797600904558; Fri, 18 Dec 2026
 05:35:04 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-dw-axi-dmac-apb-regs-dbg-v2-1-a1fdfacc934f@gmail.com> <sashiko-outbox-277727@kernel.org>
In-Reply-To: <sashiko-outbox-277727@kernel.org>
From: Chuanhong Guo <gch981213@gmail.com>
Date: Fri, 18 Dec 2026 21:34:53 +0800
X-Gm-Features: Aa3M54qLnL51Blvl3uRV-22w01vUtuxtTe3RCS5rbQDky2mxXAB7hZJL9ProOGA
Message-ID: <CAJsYDV+OMVYi+=E4PNwbbx8NkRgHQQene4yO_27s8ERMBWRn7Q@mail.gmail.com>
Subject: Re: [PATCH v2] dmaengine: dw-axi-dmac: drop messages about missing
 APB registers
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 9:12=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dmaengine: dw-axi-dmac: missing Fixes trailer for commit
>   32286e279385
> --
>
> commit 4b28aa32806fb20b24efee463b026246b4c3fbce
> Author: Chuanhong Guo <gch981213@gmail.com>
>
> > dmaengine: dw-axi-dmac: drop messages about missing APB registers
> >
> > Only platforms with AXI_DMA_FLAG_HAS_APB_REGS have APB handshake
> > registers. On platforms without them, such as Sophgo CV1800B and
> > SG2002, dw_axi_dma_set_hw_channel() logs "apb_regs not initialized"
> > on every peripheral DMA transfer. With debug logging enabled,
> > dw_axi_dma_set_byte_halfword() also prints the same message.
> >
> > Return silently in both helpers. The absence of these registers is
> > expected, and probe already fails if the driver cannot map them on
> > platforms that require them.
> >
> > Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
>
> [Severity: Low]
> This fixes the error-level log spam introduced when
> dw_axi_dma_set_hw_channel() switched from dev_dbg() to dev_err().
> Should this include a Fixes tag?
>
>   Fixes: 32286e279385 ("dmaengine: dw-axi-dmac: Remove free slot check al=
gorithm in dw_axi_dma_set_hw_channel")
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dw-axi-d=
mac-apb-regs-dbg-v2-1-a1fdfacc934f@gmail.com?part=3D1

Argh. I forgot about this one when preparing v2.
I'll add it if v3 is needed.

--=20
Regards,
Chuanhong Guo
