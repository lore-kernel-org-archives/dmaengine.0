Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492525;
	b=o8HYd11Gage+N8hA2fKoJlhz5xaqjU56nFYXE6jFCwd2ESSd8Z7qNwc/xa3TENi01W7E
	 0267esZ5UDPJ897zasRFgOsjw5Eye1vJQn6qMy+hd3oc3QsstwKqHSr5/LzVHxZ+zo5QZ
	 nNds3uRg80jPXlWFHpuAL3elmRJemfgy/ogREGc/215qwVVb4XaCDasxzlPktpS7232Sn
	 HL1E/ktDu++cBGTKyPYcKYJ7XL0xQm3l7XjD7Jm7ZRb5eASFhU7ucNBmnyGhSVTM85CYO
	 9QOZc9/AVzrouYo6p+K0BLdhE66+TSJ05+xtpATXY8Mrw7UxijcI20mT2GHNm39EGow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492525;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UWPz6JHz8XrqM6oO2ZQ4TScywJTsYBOC0icYoKisubQ=;
	b=sJzOsvm5nJ41QnpGdJt7MBtS77ShFV75NMQwBZZ9KETgtcxmd8uC1Wi8jIZ973HsZO0S
	 kOXCNgqFRJgXazBN7BGZLGIkDG+JUN2jdLl72/VhTiudF3b0rRPpII1jAuAdfT5TQizuD
	 KbZz3LBZROcO0K8z54l9m6HvnasNlrMaXz0frVjkRMeG9JcbnumfoxCyjsnM/QGGrqm9r
	 1/7jK9dfTEGRyTT9Kcg6XsQ7+XCUECrzPN5FWSle19qzVvttYvA0LSa1o8h+v1N25DYNo
	 ffOpzBEFutPdLD3QzDF3CmxadTbtK1GJOZOt+qd/6pYnnwBJ4Pi+EHjw2LSvqS8LE9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdDqU8sS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF5D606A31F;
	Mon, 28 Dec 2026 21:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdDqU8sS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D441F000D9;
	Mon, 28 Dec 2026 21:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798492525;
	bh=UWPz6JHz8XrqM6oO2ZQ4TScywJTsYBOC0icYoKisubQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UdDqU8sSO37CRT9Nz5ZEJpM0sZinSDGn5po/3+jmqg7JM27wCUGICwor/XUQ4Fnj7
	 iD5XoF9l8v/216PSiSYn8TJOzA422muX57OxlBdcj82b5pQOWOuM9iYaknR9Y2YyUV
	 Ltx/nfJnUgumXm3EhgibGVTbZdhGcR1aaT+KuLGvNch6rO/SBDrm9Owdg/gr67jvO3
	 wX5Ci6G+nDJ28yn7reje4eUMKm7BnaY8NJua9MC4liIvLrka1zstmgJeieVmJndsZ6
	 WwH2TWWo1738fBwfRMC/vT5jSe0v1oq7r9MEf8bc3CzZeE6WhByDSB36AgXhjE349n
	 evEBJFYdOKXUw==
Message-ID: <sashiko-outbox-290892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 8/8] dmaengine: sun4i: limit IRQ redispatch to
 channels needing service
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-8-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
 <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-8-1d58e487b30a@gmail.com>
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
Date: Mon, 28 Dec 2026 21:15:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: sun4i: missing Fixes trailer for termination
  waiter-stall fix
--

commit 49ab75c8509151673b05e859a6509d948bb6e841
Author: James Hilliard <james.hilliard1@gmail.com>

> dmaengine: sun4i: limit IRQ redispatch to channels needing service
>
> When a transfer is terminated while another virtual channel waits
> for its physical channel, the waiter can remain stalled: termination
> releases the slot but no completion interrupt follows to dispatch it.
> Capture waiters when retiring the channel and retry them after dropping
> the terminating channel lock. Exclude the terminated owner, whose
> queued work has been discarded. Recheck each waiter under its own
> virtual channel lock; failed claims queue again.
>
> After a non-cyclic transfer ends, the interrupt handler takes all 78
> virtual channel locks to find work. With one completion and no other
> work this costs 79 virtual channel lock acquisitions, including the
> one to handle the interrupt itself.
>
> Record failed physical channel claims under the device lock. When the
> IRQ handler releases a batch, take the waiters and add the owners of
> the completed channels. These owners still need to finish their cookies
> or start their next segments. Visit the resulting bitmap in the same
> order as the old scan. A single completion with no waiters now takes
> just two virtual channel locks.
>
> Take the bitmap under the same lock as allocation so a failed claim
> cannot race with the IRQ snapshot. A waiter may have been terminated
> or started before retry, so recheck its work under the virtual channel
> lock before dispatching.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

[Severity: Low]
This fixes a pre-existing stall where sun4i_dma_terminate_all() releases
a physical channel without dispatching waiting virtual channels.  Should
this include:

  Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on=
 sun[457]i SoCs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-submit-sun=
4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com?part=3D8
