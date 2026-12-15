Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322024;
	b=PGxjD6tKIie43VRPsdwhD6CTaAIqKM4nHmLc27D8dbUo/yRyV2720QWXr3e8iPSEwM1b
	 SZr5uQhOkRGEDYVmBHD+L5cUkCW6RSLH/iQ5iAO/M/G4uQg+tR5w6spAc7jtoZfwoJ5BY
	 yFvCb8KAEdU4ZJ+bP0hCAeY2pXqzg3SrV2DemV1huwRI0eD/JqcU+DdooxBn9/99vEMV6
	 Vx8F5ZyotBy5+68DQx1HSlyOKTyEUJOyBsXA0zpsEOUYM5sR7HJ80ozARJBeYRe/hD/bD
	 mpfUMdiUf9I/g0Hidww4RCoJm2BMQ2/RBg96b2Ax3eRTz6sBRcyfUrDMzILyeqT0Tog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322024;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=omSzDTgWIJ/uUDlgMVytbgwHVgo6TxHCcReOCecRM6k=;
	b=ivhzFsDd3KfuKyVL+dlrt5d2wv+5XvFTyDIQfDuZWXIkJLA9xTogKBETr6lG6nLtnaPG
	 jNX0w6Ur1HmnXCjidXCqcePQJcmTRApk/V4vxct4kE2g329SN/JBOfXWLUkDPPtpq/UrZ
	 YKMJkAC+vwT1Oh6EE0G6I9l7f8VQ4ZM38xzJ3oyLPI4Ysotu5Gj5RWvXQkjVeDMGXEpdR
	 Y93mA3wdIhBt0B1zkBc019oGsQwd/uMgwbDTyH5KuxZHR3BSMvawv3kfq8RPT3PSH6XFe
	 JzdwBCdylBpeFNn8tCNxdyqG+8fiP+o01QcVBaqi1oLz5qNZvpYhE7rezyuYrnjyD7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lOIL4FI7;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D3E606A32C
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 08:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D3E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lOIL4FI7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=om
	SzDTgWIJ/uUDlgMVytbgwHVgo6TxHCcReOCecRM6k=; b=lOIL4FI77tnXN+m4Ob
	f070E2VZvhCQXSlXwIcmlLMlWzaPfVXntSAvdpEIgHcVdijr+Pyv73mAABHkZX4U
	5vscbLBZpOOVdw78FoNZvmmtc8ydyCzNISLYbB3L4y/R3a6YirgZA8+MvrpwrLQj
	6yVGiadyGQ1pRXYsy3QIW5QOM=
Received: from thomas-vm (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCn2J_89CBrVouYLw--.54253S2;
	Tue, 15 Dec 2026 16:06:32 +0800 (CST)
From: Thomas Zhang <zht_304@163.com>
To: vigneshr@ti.com,
	vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	tony@atomide.com,
	dmaengine@vger.kernel.org,
	Thomas Zhang <zht_304@163.com>
Subject: [PATCH v2 0/2] dmaengine: ti: omap-dma: Bring back errata i378 workaround
Date: Tue, 15 Dec 2026 16:05:56 +0800
Message-ID: <20261215080558.479620-1-zht_304@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214053147.372439-1-zht_304@163.com>
References: <20261214053147.372439-1-zht_304@163.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgCn2J_89CBrVouYLw--.54253S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar1DAF4UCF4kAFy7AFW8JFb_yoW8Gw4xpa
	ySgwsIy3sFq34akw4fWF4jqFy5Cr4rGrW5Jrn7Gwn8J345Cw1vvFy3K3Wjga4UAFyfZw1j
	yFsxCr1Durn0kaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pi2jg7UUUUU=
X-CM-SenderInfo: 52kwsjiqu6il2tof0z/xtbC6gliJmsg9QmtZgAA3b

Errata i378 requires software to explicitly disable the channel
after a transaction error. That workaround was lost when the IRQ
handling moved into the dmaengine driver; DMA_ERRATA_i378 is still set
up in arch/arm/mach-omap2/dma.c but has no consumer left.
So bring it back.

Here is the AM57XX SoC errta i378 description from TI doc:
CRITICALITY
Medium
DESCRIPTION
In case of destination synchronized transfer on the write port (or source
sync with SDMA.DMA4_CCRi[25] BUFFERING_DISABLE = 1), if a transaction
error is reported at the last element of the transaction, the channel is
not automatically disabled by DMA.
WORKAROUND
Whenever a transaction error is detected on a transaction on the write
side of the channel i, software must disable the channel(i) by setting the
DMA4_CCRi[7] ENABLE bit to 0.


Changes in v2:
- Add a commit to factor out residue calculation to
  omap_dma_get_residue()
- Address review comments from Frank and Sashiko AI: also include cyclic
  into the workround.
- Update the residue in the abort process for non-cyclic desc. It's
  suggested by Sashiko AI.

Thomas Zhang (2):
  dmaengine: ti: omap-dma: factor out residue calculation
  dmaengine: ti: omap-dma: Bring back errata i378 workaround

 drivers/dma/ti/omap-dma.c | 81 ++++++++++++++++++++++++++++++---------
 1 file changed, 63 insertions(+), 18 deletions(-)


base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.53.0

