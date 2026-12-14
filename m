Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229394;
	b=TJTjQGi0IZh62kkJf6XDB/7WSr9Yfx/SFmH25UDpxUDbpUlWE5XO/FjlZrrjXi2qB8ve
	 gugQy1X6gJShs+WYrApxUUm5NfIrnuoYDqsSh4Fd0308TMw3EMCmhsgBpem++Yp1hbljL
	 Ik9yLrtGT2ZrHS4VoNJmkxTyGUEgGbehxzVrfuPiRCLlgILqsWsW/DTJUXnwadMuOVnUo
	 oGlcTmRt/5rMZSQDDQNREwbjUQ570RdJr6eor8ItRRKklznE9G/P1vtW//XtAftcXd+1H
	 IlFv6O9CYHJ2okXbKNVV8bSWi5rVmKrvlYl+0Xj4ev+hAq9APB6mph9lep1TUrylIyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j7Buuq5ip2mUhRxesbuLlyBAAtbv+1p9SRxHRw17ckQ=;
	b=wH1cppjMjdjPQUebsurR4/2W5SINSt4kYRxcGQHmwNG3Ga9KTCixIJ5cUqE9358c7R2v
	 iG1MpvDUt8wq40TnqrnxwEcy8MbcUEHmorETYv9pjieoJR+lf4frPFoGgWV5J2bsS1zkf
	 AfaNVHOwVdkp8i52WTZamvF/XbvQXIzJMSqu4JNwsYt0/yaOf9ymYFwNOvQj3wRlPO9rC
	 lhNQrf72b/X0JhA8AmDhMrDK3TYfrm9ebhl4M9ziQ0mWE1mBoDjBfAMA/SDopObqIn324
	 j0v8XpWR7f5yTzldaQypesy6G4m1efJSCuSXHMHnT8bd+aUBMV4jsfgwYkybVNs7atg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdLZV+eL;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B0E606A32D
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 06:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B0E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdLZV+eL
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f05bc71e01so16777295ad.0
        for <dmaengine@vger.kernel.org>; Sun, 13 Dec 2026 22:23:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229393; x=1797834193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j7Buuq5ip2mUhRxesbuLlyBAAtbv+1p9SRxHRw17ckQ=;
        b=IdLZV+eLxRM06EDPUwNuHqQR8Y822W6bJMGRfIAJdou7s5TBk97FFg5o9mG8pAhiIk
         EaGEoy4dp6BvWypQ7lQXcehX2kReu4zdE1uQOz78J6Ifewc68ZzRtysCPPCdOIm/aMSa
         DrnndcISDLics2ayxIIKQvhmhDVXhgb5ic4hZEzDNRKzGZWwSQcdE3MMBZGPSwpdQBNL
         SfbnVp7/b8jYEdXcXicWCNig+PpaEOOPGmgwoGJ4cVhVuAzI9i0ynN7MwdhtB4BCYxRH
         y4g2448K+fr5RnUyH7SAosrGiO6hwgu4pAwn25R9REKOpERaHh+doN1FbLnF+eKAiVhG
         swoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229393; x=1797834193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j7Buuq5ip2mUhRxesbuLlyBAAtbv+1p9SRxHRw17ckQ=;
        b=KrvaoF0T58UG23NV9UlvEz0fHokRGAKYlFrlTqdvxJ56lEd2d5ZnoE2e2vQN34WSxf
         JTXC6sjn75l3iRlPylGeDAMD5cdjeZOyzUnjrSdEoRQ029HrXpbAgEJ/AQCqeZ40uJCX
         ipEJf/m3QeOMuD5YzM5XkGvboNFrTIQQyEIgJo1GNWzn1QwVLUkIYAzL2sIklRXdNcgT
         qq2Gch0yMKaVWSNc6kxwuoyrPwpCWUjwSe/8P3d4Qka+QIk8UZ+zEmcViG4ykoUDXW5G
         3h0+8UqKh62fCpbT1V3UNr6V3jr/JcyrOBGbFWcqNcEbBPMd/sgTe4a5Lh4/ZOKRW2DU
         /aUg==
X-Forwarded-Encrypted: i=1; AL+hErGIiC6MEEdBAETYIKZwvlIcSnHo7nfJHoys4+isxyz1H6/D9CYOpKSTtAIplvjXl1G7nH1JXt5JrCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1MzaGbXYoeAZasDgau7EZDSvbrLlvvspYNSaO41zFeFPxeYX6
	oJat+JbUg46vSbx2FEqX5IAYa0nujazi9k7iutu+yar+owfQnaA/qzLy
X-Gm-Gg: AZFdTZfu2V//vrRMZEJ5ChzBDW+MQx++B0bIqBpSRzdn5E0LU7S8981Rz85PZbgzudx
	kwdwoVN2IUt1YBn173HJojqwWuFYnjTUIcWFIu9an9MMKFbC6FHm+k0EUZ+rD2u1jlryei4lvAc
	qu7lM7H/lM+H7XnPVMocMhzstDOqT4VhNoC0PE6vKF7k+HMYUOeo6Se6YgX3/yK3XkMFtZz9YmS
	gzJQ/EvyjIo7wStH8gyBwK1sy8FbFic54dAgpyBO4gFQF0WdLwdV7Scqa5l5VTJINdXKzHj87C8
	G46jIG2f94jroREnSDB5zcUXOsSzEn2Oc/vSxSTDKnDuNwi3tD8AZu8CMl9ggQwojNgt9munBPq
	wKCqD0QaChxV7WLHHxF9U0Xw1dTbVVkKcVqWkDJw5uUcBtVtKZCbUoPoNUBoPRVm+vaZFtTFmWx
	g93qPm6WufcjM9h35sDB0VULbaeEJnRw0Wv/IOuNlb6Cx05k4jUDena2lFbTf5ctii3uo8n65Dr
	V5lf+1AW4caeFr0pfVSyUGTMvjCv9R0RJjxqyn03eUJl8Z65wqPpP3xUhIAGVYVpbXdrJz2rUVI
	TLZLi3AaR8k/5pANRUw3hH0x3CID91HEp+KozU/xYkavuucGhkH+aJXZEr58XEBK36phVvWls98
	LaYOfdO/p1ctT92VC4PXgpAt+LfeXWd431nOr
X-Received: by 2002:a17:902:ebcb:b0:2e9:5175:2eb with SMTP id d9443c01a7336-2f4a920d7cfmr43475495ad.1.1797229393054;
        Sun, 13 Dec 2026 22:23:13 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9586bsm32261725ad.56.2026.12.13.22.23.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:23:12 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: Shan-Chun Hung <shanchun1218@gmail.com>
Subject: [PATCH v5 0/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Mon, 14 Dec 2026 14:23:04 +0800
Message-Id: <20261214062306.1936887-1-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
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

This series adds the PDMA controller driver and DT binding for the
Nuvoton MA35D1 SoC.

The driver supports memory-to-memory, slave scatter-gather and cyclic
transfers.

Tested on the MA35D1 SOM board with Linux v7.4-rc6:
 - memory-to-memory with dmatest (2000 iterations of 1MB buffers, no failures)
 - slave scatter-gather with a local (not yet submitted) QSPI patch
 - cyclic slave with a local (not yet submitted) I2S patch

Changes in v5:
 - Address comments from Frank Li and Markus Elfring:
   - Validate bus widths in device_config().
   - Use a dma_pool for the hardware descriptors.
   - Drop the length checks expected to be done by the dmaengine core.
   - Use guard(), reduce the scope of locals, and use an enum for the
     descriptor register offsets.
 - Address issues identified by Sashiko AI review:
   - Take irq_lock in issue_pending().
   - Clear PDMA_INTEN and synchronize the IRQ in terminate_all().
   - Disable the channel when a cyclic transfer is aborted.
 - binding: put clocks before interrupts in the example.

Changes in v4:
 - Address issues identified by Sashiko AI review:
   - Call vchan_synchronize() in free_chan_resources() before freeing
     descriptors.
   - Add irq_lock to serialize the interrupt handler against
     terminate_all(), avoiding a stale status completing a new
     descriptor. Rename the register lock to reg_lock.
   - Use devm actions for hardware disable and tasklet_kill in probe.

Changes in v3:
 - Use dma_alloc_coherent() for the hardware SG table instead of
   kzalloc() + dma_map_single(); defer descriptor free in terminate_all().
 - Rename ma35d1_desc_submit() to ma35d1_desc_prep_done(); prep() only
   prepares the descriptor.
 - Rewrite the IRQ handler: read and ack TDSTS/ABTSTS once, then iterate
   the set bits.
 - Address issue identified by Sashiko AI review:
   - Terminate the descriptor with vchan_terminate_vdesc() when a cyclic
     transfer is aborted, avoiding a use-after-free in vchan_complete().
 - Request the IRQ after the DMA device is registered.
 - Use devm_of_dma_controller_register() and
   dmaenginem_async_device_register(), and drop remove(); a devm action
   stops the hardware and kills the tasklets.

Changes in v2:
 - Address issues identified by Sashiko AI review:
   - Program registers on descriptor start instead of prep.
   - Fix interrupt completion handling and return IRQ_NONE when idle.
   - Set PDMA_TBINTDIS on intermediate memcpy chunks.
   - Validate scatter-gather lengths and bus width alignment.
   - Fix channel request assignment in of_xlate().
   - Safe controller teardown order in remove().
   - Drop peripheral timeout support to simplify driver.
 - binding: describe the hardware in the description, and drop
   dma-channels and the dt-bindings header.
 - Use a fixed number of 10 channels and trim the includes.

Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>

Shan-Chun Hung (2):
  dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
  dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver

 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     |  71 ++
 drivers/dma/Kconfig                           |  12 +
 drivers/dma/Makefile                          |   1 +
 drivers/dma/ma35d1-pdma.c                     | 663 ++++++++++++++++++
 4 files changed, 747 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
 create mode 100644 drivers/dma/ma35d1-pdma.c

-- 
2.25.1

