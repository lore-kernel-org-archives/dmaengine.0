Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895891;
	b=Dl4pcDiunwjZ3fm86cfFwQsBFv2NdUzu/vQhDiZoRwefs4xs2hrLdfH1C5hhDnYMe6Vk
	 NJMqHl6zcS4XYQcCba2czFhag5xj34SntALb4qx83mTWQX8qKJ1JVC2pFMouO3CKaMFvd
	 WUKEs2zwKIGDYGM6eJuJgJZkgyFIDIjSvYWHiDScD0g7ux3aGZHkTGV4t0YVXIv2baHJL
	 D9Gg1+WQxws7Hqfd+K3pPeIrQZtzHV2OK7uQOqRbQAULl5AhubBNRiyUdD7CfCGPLMUoI
	 uTLFxW/Bkocun8TppGOmwzyT8UjEWoaaMU5ON/JW/cRore4w9J83QzFKe3t3yj9HPDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895891;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kqHSeuX+fmZ8Nv31bKim+Q3WYQxsVM81pTdhkeSfCi0=;
	b=YTOx7qw1wDU0A9F17kcbRrL+0zXjgsTS/+LkHoKQ9e2FH5bkud82FiUllOfBekXS4HMU
	 S2+uuqhV4zaftJ9XEncDnCcvKmDOkLjhiWB/ipBTxHfpA6RMGQ/Ve1T+2n4qlq5Ql2FCm
	 PF5Zan/uoij5+/eLfbuqDUIMfyKrL7AKWgQGafRxl8+fqk3VBcMRYWKmiIcHx26FnyYn5
	 HQXb4gLZbF1O+yw3q8kAFU1fFIoi68RSlTuViet9emv8lLrEuh4cf91PnKbnkp7Bt60bU
	 O+/nV/Py+werbW2Sd3Z8wy2NDXwpKyzTxFIwZOuIQMd6D+b8C4wN6faK1nZZU5XInLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTHXfPKu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807D4606A323;
	Thu, 10 Dec 2026 09:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTHXfPKu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157EC1F0092B;
	Thu, 10 Dec 2026 09:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895891;
	bh=kqHSeuX+fmZ8Nv31bKim+Q3WYQxsVM81pTdhkeSfCi0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MTHXfPKu8pCM39s8frvtEd8MGzR5lYcg3BODFXPjK7JYK3ltMdd7JiIT4qRnHSk1R
	 OimUpfs4W0jhQDhJkvp5Z5EUv9eK45szGvfrqCXLtneRBz2vJLK8SiyEgPDqSE5Hox
	 knddBr+oGri1PHrblvcvjYp7DxNAy4/SH9re4SSWRjKjGZiDYbxhowzPgW2GzwQkpN
	 dd3Y9TuiQvYihyQn9cqe5mxOibvo0lJJmNndhGoEzdlavDfE67icIBnZw12Tt3cjTp
	 nmB709BEQ1ovn5nRh5XQ83q+ls63SbzCd1s42N/W+fo5/3j+9PEnN1k8keUsD/haQL
	 lcoPtZdn3qzwQ==
Message-ID: <sashiko-outbox-260715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/4] dmaengine: zynqmp_dma: avoid duplicate probe
 error logging
Reply-To: sashiko-reviews@lists.linux.dev
To: "Golla Nagendra" <nagendra.golla@amd.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210-v7_reser_series_adma-v9-3-381e4198ffe3@amd.com>
References: <20261210-v7_reser_series_adma-v9-0-381e4198ffe3@amd.com>
 <20261210-v7_reser_series_adma-v9-3-381e4198ffe3@amd.com>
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
Date: Thu, 10 Dec 2026 09:44:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: zynqmp_dma: Fixes tag cites commit predating IRQ
  error logging
--

commit 398d1cdebab01a73aa41beccf7e48fcf84fd99ac
Author: Golla Nagendra <nagendra.golla@amd.com>

> dmaengine: zynqmp_dma: avoid duplicate probe error logging
>
> Failures from zynqmp_dma_chan_probe() are already reported at the
> failure site. request_irq failures are covered via devm_request_irq()
> internal dev_err_probe() reporting. Logging the same failure
> again in zynqmp_dma_probe() adds a generic duplicate message.
>
> For -EPROBE_DEFER, the second dev_err_probe() call can overwrite the
> previously stored deferred-probe reason with a less specific string.
> For other non -ENOMEM failures, it produces redundant error output.
>
> Drop the generic caller-side dev_err_probe() and keep error reporting
> at the original failure site.
>
> Fixes: b0cc417c1637 ("dmaengine: Add Xilinx zynqmp dma engine driver supp=
ort")
> Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>

[Severity: Low]
Does the Fixes tag point to the right commit?

Internal dev_err_probe() reporting in devm_request_irq() was added in
commit 55b48e23f5c4 ("genirq/devres: Add error handling in
devm_request_*_irq()").  Backporting this patch to older stable trees
without that commit would make devm_request_irq() failures silent.

Propagating -EPROBE_DEFER from platform_get_irq() out of
zynqmp_dma_chan_probe() was introduced later in commit 0266dac57019
("dmaengine: zynqmp_dma: Fix chan probe/remove error handling").  Should
this cite that commit instead, or drop the Fixes tag?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-v7_reser_s=
eries_adma-v9-0-381e4198ffe3@amd.com?part=3D3
