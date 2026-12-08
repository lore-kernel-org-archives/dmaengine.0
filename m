Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.201.215.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721231;
	b=y5+bS3mDNCDKJwITJqfYi93MCbc0n2vf3TNNxBpgsLXhJ4xwwXAgz9MML5NjSk9Dopav
	 7qA5t5WGS5UqHp0Pv6lpez/kuabpEr1iyDkqs+U+pGC2ANDcWmQarwSGCy9KH1x7JyNfE
	 97wDRJJpT7XcOV58k6IuHs5GFdKCZngp1kLAd8hTl5q0dh4n+Npig+lIwiRIB6Q0zLGm0
	 xY6zfgrwOqVSiUJJ17+FmweG9LCPza3Y6qA+S7fxfI+ttZeX1hG1r515YSkkPrt3sjCS1
	 TdYBQ37bb1nksgiYBOt89iImnxuKu3SYbO0t924i3ZUSB5IUDq3yAFGhQUletRKR99A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721231;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:From:To:
	 Subject:X-Mailer:References:In-Reply-To:X-Virus-Scanned;
	bh=avtgY+s/pUSGAgM3h+Jv7vucCVpoOEHdJn0L4FRRm7g=;
	b=fRpDFioO6FMZx19g1yby+i6Sl+9PODewIy37brJQbFj62RkLU6mJnzA1ss/Mm0Rd2NxP
	 n3sYLmZ1yyweFUnlCxdlRVxJ5xBTACJwYe1StQsJIOY03beTfYMnD/NX9PtiHJ/XycUDM
	 z13gJMnBaf6siLa6odIVA267FOTEX3jy6lWnnAhUuaQnbENo268qbPnoOJapesA+tYc2z
	 jVpvYTxrrEJXgdL1eY4vfypA9TJwNdMooTu/Lu/WzUu2DyROl9tB5tlKrHdx/44q6nthf
	 76cog6Q+BEV+GFTiOxGbnYQeQo+KmlA5CS32R9BROurEbqNf0nAk3gXhBSLAqYgHd2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=folker-schwesinger.de;
	spf=pass smtp.mailfrom=folker-schwesinger.de;
	dkim=pass header.d=folker-schwesinger.de header.i=@folker-schwesinger.de header.a=rsa-sha256 header.s=default2212 header.b=DH5fpMNj;
	arc=none smtp.remote-ip=195.201.215.122
Received: from www522.your-server.de (www522.your-server.de [195.201.215.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE33606A31D;
	Tue,  8 Dec 2026 09:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=folker-schwesinger.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=folker-schwesinger.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=folker-schwesinger.de header.i=@folker-schwesinger.de header.a=rsa-sha256 header.s=default2212 header.b=DH5fpMNj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=folker-schwesinger.de; s=default2212; h=In-Reply-To:References:Subject:To:
	From:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:Mime-Version:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=avtgY+s/pUSGAgM3h+Jv7vucCVpoOEHdJn0L4FRRm7g=; b=DH5fpMNjA0dxhUnVYgoENOxeM/
	QU8ikITBvorayRzFgbd3FWy4Fv4mRj9TTy5UFALiAKtCGcLGq3EqKWymD+gGeV9fZQd8S0sY1P6OL
	CrT5T7hMIeyHOC7d08UpEJw/msvvrVUzrqcb7hIMB1kBBmx4RPWxrgOI26NAOGSbJUOuzfq0wWDt/
	sptWau2aor270Dj6YufbFtlCxkhvGK4OgaHuGLZDH3PKMmVC5yTQx5nL4qqQccF2nxREoNdiegriw
	/v3j3WRHp5bf3+wka02OLLTlmIhqukRnxt37jLp7Ma/6MyaQ8m9rt0V2XroxCBFGGIbh3A3MoBqKq
	FFrS2snw==;
Received: from sslproxy08.your-server.de ([78.47.166.52])
	by www522.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <dev@folker-schwesinger.de>)
	id 1xarGY-000P1e-1Q;
	Tue, 08 Dec 2026 10:13:42 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy08.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <dev@folker-schwesinger.de>)
	id 1xarGX-0005Ie-2Y;
	Tue, 08 Dec 2026 10:13:41 +0100
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 09:13:41 +0000
Message-Id: <DNF8IMC381EI.2ARU9JI83MZIE@folker-schwesinger.de>
Cc: "Frank Li" <Frank.Li@kernel.org>, "Michal Simek" <michal.simek@amd.com>,
 "Suraj Gupta" <suraj.gupta2@amd.com>, "Radhey Shyam Pandey"
 <radhey.shyam.pandey@amd.com>, "Alex Bereza" <alex@bereza.email>, "Tomi
 Valkeinen" <tomi.valkeinen@ideasonboard.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
From: "Folker Schwesinger" <dev@folker-schwesinger.de>
To: <kernel@nullptr.com>, "Vinod Koul" <vkoul@kernel.org>,
 <dmaengine@vger.kernel.org>
Subject: Re: [PATCH v2 0/3] dmaengine: xilinx_dma: Fix AXI DMA descriptor
 ring ordering
X-Mailer: aerc 0.22.0-47-g11dda97675fe
References: <20261115-xilinx-dma-work-v2-0-681ed00c15a1@nullptr.com>
In-Reply-To: <20261115-xilinx-dma-work-v2-0-681ed00c15a1@nullptr.com>
X-Virus-Scanned: Clear (ClamAV 1.4.7/28205/Tue Dec  8 07:27:31 2026)

Hi Jeff,

On Mon Nov 16, 2026 at 4:43 AM CET, Jeff C. Jensen via B4 Relay wrote:
> No client in these tests uses the dma_vec path, and the vendor kernel
> lacks 607869003479, so the dma_vec path and the transfer chaining that
> commit adds are build-tested only with these changes.

I tested the series on two different Zynq-7000 boards, each with a
different AXIDMA configuration (see below) with an IIO DMABUF client,
going through xilinx_dma_prep_peripheral_dma_vec() with transfer
chaining, covering the S2MM path.
My tests did not find any regression: every test passed with and without
the series, with the same results (data integrity, transfer
performance).

Kernel:

Linux 7.3.6 plus our board support and IIO driver, with no changes to
drivers/dma/, drivers/dma-buf/ or the IIO buffer code. It already
contains cee9c863ee68, 7ed1e3070c9b, 38433a6fdfb7, 607869003479 and
aa99c4d1d63b, and its xilinx_dma.c differs from v7.4-rc1 only by
5f677afc9567 ("Extend metadata handling for AXI DMA and MCDMA").

Boards / AXIDMA setup:

Each board uses a single AXIDMA S2MM channel in scatter-gather mode.

a) Zynq-7010, 32-bit DMA data width, sg-length-width 26
b) Zynq-7020, 128-bit DMA data width, sg-length-width 23

Client:

The client uses an IIO dmaengine buffer with up to 4 in-flight DMABUFs
from the linux,cma dma-heap. The CMA heap maps each DMABUF as one sg
entry, so every transfer is a single dma_vec entry that the driver
splits into segments.

My tests did not cover the slave_sg_path, the system heap (several
dma_vec entries per transfer), MM2S and cyclic transfers. Even though
patches 1 and 2 were applied, the client does not exercise the code
paths these patches touch. So sending only a Tested-by for patch 3 in
reply to it.

Thanks,
Folker

