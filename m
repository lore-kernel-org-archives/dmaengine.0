Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679894;
	b=iD98o9GWa4YbKJaMRYuIGiaCqTsWhv56g/vgJ6q+LojDaQXU/25n0/3dMek4Q/GGifc3
	 xWt5wvyIci5CxA0RZMBBc+0IqKJi5e8WEL2zyAkTq4YqHPPJ+aeGHmcpXXIbQ/IJY7ynQ
	 VNNxPN70A53Q4zdlLSNrUa2xliGQc5al8Svl84dXo/8XE3gcHwK6BI7kpLFJHPACiIVRK
	 CgBSSFkGz0Rjz4Adr+nV1KjWw/RDCdxfp12obr7PsTIUihgKRdBcRmCoLLQo3Y8HCV3SO
	 hYXgt9YB9DgohispQgV8oQevrd8+O1pex4hjY6osSgy1JbtIxpah8Gus/Tz07aLUkoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679894;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dCgKk0lawPi6kt6BvHPbkEjQ7TLiaBRN9UzaNQQbgPo=;
	b=NXNLNGzpRf3siEUqsGIA5WnYYRdUqYr6iQQ1nxVIy2b6KHk4Y9dNQc97ZYbCcSoU2MaO
	 veYqtagbImnu6g+eEECtHn0oMqrQiE1aa06l3eOnArSWtinsQF5aZeE92+peD1F/ciby4
	 xbUrBbd80F3vEaV956joO2E/t2zNYTa+VBoWIrXDav4NKplXoXzjl6qceLPLpNW6ha4sv
	 eQjDKD47B5zHDS9U8EJXGszZQTotgBnyRxFAPpqoT1RQXKae67zmBkmO/xBZ+Eyn9AI5/
	 33WSwomQYqYAiKAhTnT+5Ws1K5KObIbnY1Eqo5wYpn0vSTxV5ikn8zdc3EVvZWYGwSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b="FBiI/+JK";
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B724D606A32F;
	Sat, 19 Dec 2026 11:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B724D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=FBiI/+JK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797679996;
	bh=dCgKk0lawPi6kt6BvHPbkEjQ7TLiaBRN9UzaNQQbgPo=;
	h=From:To:Cc:Subject:Date:From;
	b=FBiI/+JKTUmApOMBALfVKfhEgD85Bj5w+RwRSrp3PbZyKf6vjsTtC7SeROuwaSKHJ
	 J7+9gGuWr3bQq1uQDcX9eeZY6FY1a7sOPXzWA2hsT6tdT8YXjSJBH3XBrWpVhM7oeZ
	 f0lc2W1n3TflBV+nFlhwLyGocTOqEvQ94Uwp7X7pPIQiDPjmqz7pkiD7XRXd+S3bkY
	 NemYXlRbNCKgVGKKjTbR+U0gmGEvSNYha1WPHvJpMsEZKxl6nBGry4ZLAatTB/yxWp
	 jrkjLxbX1i+Tnis6xDRcmK92UghIpmk5dGZFJ5GyECIF25dGa/tuenvVqes8f8hrq1
	 AGYA9LlkdQjJg==
From: Jelly Jia <Jelly.Jia@cixtech.com>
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
	jelly.jia@cixtech.com,
	joakim.zhang@cixtech.com
Subject: [PATCH v9 00/15] dmaengine: arm-dma350: Add slave support and Sky1 integration
Date: Sat, 19 Dec 2026 19:30:57 +0800
Message-ID: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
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

Hello,

This series adds scatter-gather and cyclic peripheral transfers to the
Arm DMA-350 driver and describes the CIX Sky1 clock/reset integration.
The companion AUDSS v6 interrupt-path series builds on these changes.

Patches 1-7 cover managed registration, trigger selection, DMA masks,
coherency, IRQ/termination and queued-status handling. The queued lookup
is opt-in: existing virt-dma users retain issued-only lookup semantics.
Patches 8-9 isolate include ordering and scoped locking. Patches 10-13
add command storage, peripheral configuration, slave SG and cyclic
transfers. The final two patches describe and handle integration clocks
and the optional reset.

Prepared descriptors retain an embedded configuration snapshot and own
the mapping of the peripheral endpoint selected by the prep direction.
DMA API address translation is retained. Hardware links advance SG
segments, with empty bridge commands distinguishing payload loading
from execution. Only the final payload raises DONE. Residue combines
a unique phase tag, the incrementing memory-side address and cached
suffix lengths, without pausing the channel or reading size counters.
Addresses describe issued bus requests, not completed data accesses;
zero residue alone does not complete a cookie. Peripheral-controlled
lengths are rejected. Cyclic transfers use bounded coherent rings,
honor DMA_PREP_INTERRUPT and require the buffer and its one-past end
to stay in one 4 GiB address window.

Changes since v8:
- Keep vchan_find_desc() issued-only and add an opt-in queued lookup for
  DMA-350, avoiding changes to other drivers' active-hardware assumptions.
- Wait for both ENABLECMD and STOPCMD to clear before reclaiming resources.
  After an initial 10 ms warning threshold, continue sleepable polling;
  an unresponsive channel can block synchronous termination indefinitely.
- Avoid locking quiet shared-IRQ channels and re-read pending status under
  the channel lock. Clear stale status at resource allocation/release.
- Pair command allocation and release, use kzalloc_flex(), bound command
  counts, and move coherent pools to individual channels.
- Embed configuration snapshots and validate/map only the peripheral side
  selected by the prep callback. Report burst and command-count limits.
- Retain hardware SG continuation and max_sg_burst=256. Use empty
  bridge commands and unique low-word phase tags to separate loading
  from execution. Sample memory-side byte progress instead of pairing
  link and size registers; reject peripheral-controlled lengths.
- Keep cyclic length validation in DMA-350: existing BCM2835 SPI clients
  use a zero period without period interrupts, so enforcing these checks
  in the common helper would change their behavior. Honor period interrupt
  flags and derive cyclic position from one memory-side address word
  in a validated 4 GiB window, without a coherent-ring scan, cached
  residue fallback or concurrent result-field writes.
- Collect Frank's include-order review.
- Remove the unrelated blank-line insertions identified in review.

Previous version:
https://lore.kernel.org/all/20261214105632.1938335-1-jelly.jia@cixtech.com/

Jelly Jia (15):
  dmaengine: arm-dma350: Use managed device registration
  dmaengine: arm-dma350: Fix source trigger bit
  dmaengine: arm-dma350: Check DMA mask setup errors
  dmaengine: arm-dma350: Initialize channel coherency
  dmaengine: arm-dma350: Serialize IRQ and termination state
  dmaengine: virt-dma: Add an opt-in queued descriptor lookup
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
 drivers/dma/arm-dma350.c                      | 965 ++++++++++++++++--
 drivers/dma/virt-dma.c                        |  24 +
 drivers/dma/virt-dma.h                        |   2 +
 4 files changed, 921 insertions(+), 100 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.54.0

