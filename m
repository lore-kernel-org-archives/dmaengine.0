Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245809;
	b=XBrvmlRnFTf9rgY6cxj5sAA8BnWdn9PJ4MGsokq4nDQky0UquHFbWJcotM0oXUMRSWeH
	 t8KIWNpXmgpMl7jNxCe3CyHK9J9FeNVvb32OElttLZi4o+C1N4qt1878nmBpl5XN1+oA+
	 XzysAqd3qN54HFqEXPA7BjBX14t9rQfWnqSwa8AJLyEOt+Ar4wmnlNoswkOi769bfYaRX
	 vht/JxG5ppRsDbuLFDk9ianCtZiyzaobyAVD1OIfsgYYwASH6VwpLuMZDaF+BUI6hYf/C
	 3V3XDVzg5CAlDUCuCjkpr0+LbM6X7gq7wx/gwnQq1XFX9kvWzuiwnb32vODqKU6tjvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245809;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kj2q6tPGraYqM+2g6myavdQIjPd2NzY3kNq7iYrKwY8=;
	b=nOs6GpEIxUVo7WLdYgyQLNCbss/DH8kF+tb+AvyaFBkVodvmUr8DyBOp6sh3DCdGer2m
	 q0g5pggVIFiebP7s9fXd1tQjqs7sCiGxamroSQQhRjmWI597P1Ze7f8ayFETMXlBSosdf
	 vzenQZ4ohyhgtNp5Ef4WlvXmhqlnutVMf87/Ue4BAZCHGLgmcAZNeXN3oMNQv0f3ITx7I
	 PNQ7cN2gfyR+fY4M3T8XaY/L2FrN1p0ErfyyxVahKXSODXmaAZ2EIphfsfL1UCI9miRtj
	 5yWpr7a3QgY8/Z7H+Q964jKnteUnRxvlCfYXf+uQqKPOWL8ryl7FsufZ7j3OgePfh5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=FSzLOuYu;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DB9606A31D;
	Mon, 14 Dec 2026 10:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07DB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=FSzLOuYu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245911;
	bh=kj2q6tPGraYqM+2g6myavdQIjPd2NzY3kNq7iYrKwY8=;
	h=From:To:Cc:Subject:Date:From;
	b=FSzLOuYuf8x74DjXZFcqWQvRJDlBI615J9eUTV1CQSx/C5QNblWdgaZ2lncwd1+q8
	 IIdkmaWyfZVknzAQgteO4iGzvf1Gjy+RlLRyWcMU+RpZhyL8Bs/i0xNCP8H8vkgkPI
	 qPZW56Rt0XdZ/UfOYkmVYuNEJv2p5QoDML1bCidPRJ/pWsMHat2M4kAcdFuT1IWN9n
	 iFiW+p+uq8dFC0q44C0sFmFyvs0pOITmPJMNILwhqbwB20BzBjikBRob5+7ydEDb3y
	 AgFUeWyFudR+KdPFelVXDQd5mxKDCRtb0v1MCJAprWBM3H8vmyw9UeVduZX+JUyztJ
	 oUT9mZhtT7ocQ==
From: Jelly Jia <jelly.jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jelly.jia@cixtech.com
Subject: [PATCH v8 00/15] dmaengine: arm-dma350: Add slave support and Sky1 integration
Date: Mon, 14 Dec 2026 18:56:17 +0800
Message-ID: <20261214105632.1938335-1-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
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

From: Jelly Jia <Jelly.Jia@cixtech.com>

Hello,

This series adds scatter-gather and cyclic peripheral transfers to the
Arm DMA-350 driver and describes the CIX Sky1 clock/reset integration.
The companion AUDSS v6 interrupt-path series builds on these changes.

Patch 1 switches to managed registration. Patches 2-6 fix trigger,
DMA mask, coherency, IRQ/termination and queued-status handling, with
the queued-status lookup updated in the shared virt-dma helper.
Patches 7-9 prepare command bookkeeping and isolate mechanical cleanups.
Patches 10-13 add the command pool, peripheral configuration, slave SG
and cyclic transfers. The final two patches describe and handle the
integration clocks and optional reset.

Linked commands use cacheline-aligned coherent DMA pool allocations.
Peripheral resource addresses are mapped during device_config(), and
descriptors retain references to their mapped configuration so that
reconfiguration does not invalidate previously prepared descriptors.
DMA API address translation is retained.

Changes since v7:
- Move managed registration first so it can be picked independently.
- Separate include ordering and guard conversions from functional changes,
  and drop unrelated blank-line changes.
- Search submitted cookies in the shared virt-dma helper instead of a
  driver-private helper.
- Split the former slave/cyclic patch into command-pool infrastructure,
  peripheral configuration, slave SG and cyclic support.
- Cacheline-align coherent command allocations and use a flexible array
  for descriptor metadata, retaining separate DMA-safe command buffers.
- Map peripheral addresses in device_config(). Reference-count mapped
  configurations so prepared descriptors survive reconfiguration.
- Allocate OF slave channels only from the registered channel list.
- Collect Frank's granted reviews and retain existing binding reviews.

Previous version:
https://lore.kernel.org/all/20261117094335.1393735-1-Jelly.Jia@cixtech.com/

Jelly Jia (15):
  dmaengine: arm-dma350: Use managed device registration
  dmaengine: arm-dma350: Fix source trigger bit
  dmaengine: arm-dma350: Check DMA mask setup errors
  dmaengine: arm-dma350: Initialize channel coherency
  dmaengine: arm-dma350: Serialize IRQ and termination state
  dmaengine: virt-dma: Find submitted descriptors by cookie
  dmaengine: arm-dma350: Track descriptor byte lengths explicitly
  dmaengine: arm-dma350: Order includes
  dmaengine: arm-dma350: Use scoped channel locking
  dmaengine: arm-dma350: Add linked-command pool infrastructure
  dmaengine: arm-dma350: Configure peripheral transfers
  dmaengine: arm-dma350: Add slave scatter-gather transfers
  dmaengine: arm-dma350: Add cyclic transfers
  dt-bindings: dma: arm,dma-350: Describe the CIX Sky1 integration
  dmaengine: arm-dma350: Support integration clocks and resets

 .../devicetree/bindings/dma/arm,dma-350.yaml  |  30 +-
 drivers/dma/arm-dma350.c                      | 939 ++++++++++++++++--
 drivers/dma/virt-dma.c                        |   4 +
 3 files changed, 885 insertions(+), 88 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.54.0

