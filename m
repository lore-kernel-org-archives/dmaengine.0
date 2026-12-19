Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721392;
	b=cQSp0cklqBaNvX4SJSPeLNeUWCoxWbrx+QaH3cXu1dDJ0RlLFFc07fHJO+4E/AEuC8TE
	 3OD6SYFadU6w0yyuv2YRlPHdzqJ8HlY3/BwOEhxmsMFJeWw7+mNXkp5iytUybxBQHHzR1
	 uhsqX8MgC+6Zhs5hW0lAT6ZnyH5dXgvuWlxZozxcsySUNvxzkjykstwVTJJm/z81BWL6O
	 E/9hvZMU7MgcdPwAyrY84iMQHZ6lJ84UTjHZmMmL3hW8ojwGxhM+91JiJP/hRWXxts8SX
	 bEwKHTvNLxI6Ce1OKVUKH5zSYcbw6P/4cmtQnjy2Am5DFH7Y9AUV0EbGS/9c+XK0KKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PxpYXiaccIm1St4JmEAfCBTDj0RJg/Nym0WapXjF/3Y=;
	b=GwAV7ttbWwOXH9oF23hlkSnLHasczzwmIqAteKhmtHxDXiVVLXJMCunR/0X3hFXYAqs5
	 iDFQQJzCPMRXv768rpGaoDBUn3pHpn3ARQdBdfLGcdBskkKtpmeDROvDlMqNNYhwdz1d8
	 Y9cbGdfdIwiP/qt7KDm35m3j2FlbDwRH4YkKw760mdUkbD+c+QfAgehefG8TnM7SQHKup
	 TXBgn53a3cmeNiQCJhxCOgTkmagLpBPRVTslvh8NukZJ6NlaM3LLYyEuvaEicUV43l6Bl
	 3lYB+myZ6GehF+GQhT6rgWEEn5rJY14xzFL9jXqSkjwOJUUqwvQMD5E30eGzc13C0/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hR87y2lB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21FC2606A32F
	for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 23:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hR87y2lB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB30D1F000D9;
	Sat, 19 Dec 2026 23:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721392;
	bh=PxpYXiaccIm1St4JmEAfCBTDj0RJg/Nym0WapXjF/3Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hR87y2lB1i5KEQFO28hpmx4PWB37haf/LpmtWZSt4c8gqHTzbfjEmVo4Kk5eutWJP
	 20X1hK3VATOOjUssjVk85w+LzU8FQJAzPaY7Cj0BqP5kLXzOFf13lqIK4U6mtzUhhF
	 DrQGFA6EE2pGlTU5N8hy6s2QudrG3ZOv4bfL7lvoDG+a5fL6ueqxeUUMYw/d1g/0dq
	 9d60dlS4JpdqtUp1gIEyIDSjnn6YL11sdXSFSmAKUb7kl4PELZE8zHQuzTEGsuWypT
	 PtIOnyYNweQvwFEVGVUjKOVK7ZsvEwK25J59A9X48eZJ/VxQNKTBqf9WMHBYkghp96
	 X36Ero8wjmvqg==
Message-ID: <sashiko-outbox-279914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: switchtec_dma: check ioremap() and put
 device on error
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261219225721.31549-1-davemadmaxxx@gmail.com>
References: <20261219225721.31549-1-davemadmaxxx@gmail.com>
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
Date: Sat, 19 Dec 2026 23:03:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: switchtec_dma: missing Fixes trailer on bug-fix
  commit
--

commit ffc230ac9846238aef276b99325129756c875296
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

> dmaengine: switchtec_dma: check ioremap() and put device on error
>
> Fix two error-handling bugs in switchtec_dma_create():
>
> 1. The return value of ioremap() for swdma_dev->bar is not checked for
>    NULL before dereferencing it in readw(). Return -ENOMEM and free
>    swdma_dev if ioremap() fails.
> 2. dma->dev takes a reference via get_device(&pdev->dev), which is
>    normally dropped in switchtec_dma_release(). If
>    dma_async_device_register() fails, switchtec_dma_release() is never
>    called and err_chans_release_exit leaks the device reference. Call
>    put_device(&pdev->dev) in the error path.
>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

[Severity: Low]
Both error-handling bugs were introduced when switchtec_dma_create() was
added.  Should this include a Fixes tag?

  Fixes: d9587042b50f ("dmaengine: switchtec-dma: Introduce Switchtec DMA e=
ngine skeleton")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219225721.3154=
9-1-davemadmaxxx@gmail.com?part=3D1
