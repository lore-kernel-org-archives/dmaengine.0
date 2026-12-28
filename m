Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491687;
	b=WjjvQqs2/yPUasiRm6yuRwDm5LFH7PMcZd6Ket4JvNFIA2zX/KTIQ/JnmeGVcLzpcqfa
	 z0uBt6+LtjnBXd6BwgUG6WTdKVQ0ntRYnDf6wYVfmxHahFKMcZ56rAJGxVqMbuhQ2lBOU
	 WpSUIkIBcMmOq3TPjX73QjrvJOzqEBRDATZLVXnBDM1XEvMWZbrLL3UCwyE8iY2cJrF2I
	 Y1ljfRRF4h7JleZreBX9h4f6Hr4MDUs5wfN7RSK70+wQc2EueSk9Iq5DZ1HuuMmWAYCC/
	 cofzxSB8vryJUSegyvp72tveJiHxTs88rj3c2c9O1+br3juA5nAfKfMsG3Oc+nzGphw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=OtSS8/QQGiN8MC+D5LAE+MJ7YdSbPY/tolophoGQzBg=;
	b=ob+lA6PhQTaSvKZtfcIf1T6R9sIcC7QWtrnVPo0PWvQBVrD9QblY4OLlOqL9tOesUy0W
	 lGkgdjmVlUksBYtnKFl+NkhzZDHDONsFHepeGebehxyg0Kq7UzCHu2xm43ejaLC9EK+Yk
	 +eMW3CmuqQ4OFEJMaQg3aVumO//r/KFtwhg8s6oCQRDiP1iEKKOU+wrGAwehnHCJIIw16
	 obPh6YhnupK0hptRK3JI/5eeBNNGmK8hbp/t3ub0nnmMOHhNjEC8UfccgXz+SdLWEFnyd
	 AbnT9pkSlK8qtkIqGIIJuSWz5/clwu+63NDrNaN2qwU5X7m7bf6QB7FJ5bkNF0GGcxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBQdBVRO;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F03A606A682
	for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 21:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F03A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBQdBVRO
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71e022635e7so2851235eaf.2
        for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 13:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491686; x=1799096486; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OtSS8/QQGiN8MC+D5LAE+MJ7YdSbPY/tolophoGQzBg=;
        b=kBQdBVROL0GJD6eTYdiI1K0zfpi2qa/dHgOjuP33plA97xWM/XOMvWdtNaxRWQ4WKl
         DJF1w+V1tqhUZ7D0eOLFdXDWKGgZRmF8MW23+lyhgEK3oIoDcc80I87NUQVQmwn2tvMD
         tttPSRferBbLnr8eMENNrBUkvLuKdLLqLL7wuU2Zu968nT5ieoVOhHEwu14i97chsKWE
         TwPtrNOLsm3ORLwDGp1iyoIQIFmXITWvljbeZsyCazKBon30GRxhKUTb5bW7cD5wz7Mm
         xB9Ez16XdEbx7Cm+8crQax+xUY0JbF6190B7sN8gG45YvXCsPSv96tKqGvwL6u4yzDCr
         jgbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491686; x=1799096486;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OtSS8/QQGiN8MC+D5LAE+MJ7YdSbPY/tolophoGQzBg=;
        b=rWe/sX5KOVgGsaXxFRXBkv912ljNYbViV1W3tIK44gyND/fSNnYxMQH3zuLJhCrUUQ
         Zm3R4gjJz5Gf7LobdI7R83xVwT/asWqd8qER1xIUgcObij7jytKNySMWjsTvDdYVZOx8
         xS1DpXpwo6y7gV0FDOhNERZTSW2zrFG+4xouhsp3he4q89iS8uzKE05OiVoLIANzUmTo
         5mAmT/Ul4If0tN7/vEKklX6+gwJ/ftb6b2UUgqQDtUsUkwP+H7tA8aRPdSFzDXBmcVxZ
         OtMLGOUJdHbL1gN5J29mPn8Ud/XRcwX9YBZ3Qw5PFq9hnvxrM05LmLebh8iIYKl1dklJ
         hbxQ==
X-Gm-Message-State: AB4q+uE+SVD2R1K0O2ulFYkQ2/yhtmwEIFDgBpcDTAxIAy/FY5kjrW0i
	I2sgCEJEYDCiEfQCs/+ByH8XM7DTp/2BRYKYY/KySL2lU+BLkp2JM5sy1/JJaQ==
X-Gm-Gg: AZFdTZc91484V8i7adsMYafcnupUZIDp5jlbhLmHe1tuimN9rF+7fDjQdAU11q0kpY4
	t23sveKa3RX0qePPcAKsMyw0kG69RUXZyaMfyGXk7LgvfE7Ggc92FKBWTmAq/8KmVtrtIHt9zJz
	slHsfLN0ew7A+SxuHyzYSpgXMohQbAIzzVrBoRx3fsgbfLOl4UX9wLnN1VVhSChQ1dnM/kpsNuq
	kCSchrLjJpchRbjEd3fi8IhTPmjCzkv0m6f9rZ1w0ODhfeg3AYnHs1uhDWpD1j+f0HrSK2mbINf
	zscM/2TqAYyLRuxb6u9lPMn26B8BjlWFM+IelqV3LQsqKPwUeBkh5PeXzyGEWoc+Mn0a/X6tQGk
	R/oN7ki0mdk8TyHCYRpE5LQ12rT6kscQJdh0Qq/zJcKY0NIvVZAVvMNTBOIwFdMBP6IISDRfXGD
	BSfB2oGJwbH+haOzsb4QgdqYaQgp0ct6OakBXb8yw95a8b4ijOGWFgknOoZAWAxv0hUK9I6X6cq
	kw2Z89JxzJcDaKUmjMkIY2b3VAUNHc269JWR3LZkpQMC2CIR2No/CctCJ1ee5lBLP3maIlL1s7S
	QIti76CD5uzMFKbK+rnTrC6XsIFQlw9bCWCY5C0XkjJKWRm/pM0XDeS0yY/fJRJ2utYmGvU6M1q
	zLISo3c+x4D7QzhRDeOqQ8KJrF69i8pmNduF0VGKrt7GmVY2scwGSUyq686vONszYrAnbF3lvZw
	bht/Yoz1jgO6HLMirg8I9/CzkG8/YrJyEuS9uhBzJUPKxAvShr6QLSEXPdAYhlFjbTN8AMBFrbg
	UCN
X-Received: by 2002:a05:6820:809:b0:71b:bfdc:456e with SMTP id 006d021491bc7-73ac8738cf9mr15792112eaf.85.1798491686350;
        Mon, 28 Dec 2026 13:01:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v6 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Mon, 28 Dec 2026 14:00:56 -0700
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOzUrEMBQF4FcZsjaS/zSz8j3ERX5uZq42rbS1K
 EPf3XRcWLuqEAgHLt85NzLCgDCS8+lGBphxxL6rwTycSLz67gIUU81EMGE4Z5KOH6HgVL9OIU3
 F0+jbNvj4RlvMMGEBOnMaDHeCGRasyaRa7wNk/Lz3PL/85Aq9QpxWfL244jj1w9d9yMzXu/921
 sepitozoyVnKj9disf2MfaFrJ2z2KhcH1UFZTQHm4RuLBO52atyq7qjqqyqdFJ7yLpJwe1V9au
 K41tVVcFyr0H7xjm1V/VWPbxVV9VmY5NzRij2Z+uyLN/Afb7jRAIAAA==
X-Change-ID: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

On Allwinner sun4i DMA controllers, a cyclic callback can still be
running when the driver frees its descriptor. Reusing a physical
channel can let an interrupt from the previous transfer complete a new
one or disable its interrupts. Queued-transfer residue can also include
the active transfer's hardware byte count. Terminating one transfer can
leave another virtual channel waiting for a physical channel idle.

Patch 1 adds a virt-dma helper for callback-safe descriptor retirement.
Patch 2 marks the lockless physical-channel owner lookup. Patches 3
and 4 correct queued-transfer residue and keep cyclic position queries
short under the channel lock. Patch 5 serializes interrupt handling with
termination. Patch 6 drains cyclic callbacks before reclaiming their
descriptors. Patch 7 retires interrupt state before channel reuse.
Patch 8 limits IRQ redispatch and wakes waiters after termination.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v6:
- Ignore stale half-transfer status for contracts without half interrupts.
- Dispatch channels waiting on a physical slot freed by termination.
- Link to v5: https://patch.msgid.link/20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com

Changes in v5:
- Document the retained descriptor's list requirement.
- Ignore masked IRQ status on both interrupt passes.
- Retry waiters only after a channel in their pool becomes available.
- Link to v4: https://patch.msgid.link/20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com

Changes in v4:
- Correct queued-transfer residue and cache cyclic residue before
  adding the interrupt-side virtual-channel lock.
- Batch completed-channel retirement and avoid claiming idle channels
  during redispatch.
- Track waiting channels so the IRQ handler can skip unrelated virtual
  channel locks.
- Reclaim non-cyclic descriptors at termination; defer only the active
  cyclic descriptor to avoid accumulation across repeated aborts.
- Rename the helper to vchan_terminate_engine_owned_descriptors()
  to describe which descriptors it retires (Frank Li).
- Split the READ_ONCE()/WRITE_ONCE() changes and the IRQ locking
  changes into separate patches (Frank Li).
- Rebase on dmaengine/fixes.
- Link to v3: https://patch.msgid.link/20261119-submit-sun4i-dma-callback-lifetime-v1-v3-0-3935aef58db9@gmail.com

Changes in v3:
- Leave prepared descriptors with the client during termination so they
  can still be submitted after synchronization, following Frank's review:
  https://lore.kernel.org/r/av8mu_ZFxNKSgFTK@SMW015318/
- Link to v2: https://patch.msgid.link/20261115-submit-sun4i-dma-callback-lifetime-v1-v2-0-fb7d258702f8@gmail.com

Changes in v2:
- Add a shared virt-dma descriptor-retirement helper before the sun4i
  fix, following Frank's review.
- Retain all collected descriptors until synchronization, avoiding
  provider-specific cyclic checks and preserving repeated termination.
- Retire pending IRQ state before physical-channel reuse and acknowledge
  events under the owning virtual channel's lock in a separate fix.
- Link to v1: https://patch.msgid.link/20261103-submit-sun4i-dma-callback-lifetime-v1-v1-1-4c5a0653104f@gmail.com

---
James Hilliard (8):
      dmaengine: virt-dma: share callback-safe descriptor retirement
      dmaengine: sun4i: mark lockless accesses to the physical channel owner
      dmaengine: sun4i: keep active byte count out of queued residue
      dmaengine: sun4i: cache cyclic residue outside the channel lock
      dmaengine: sun4i: serialize IRQ handling with channel termination
      dmaengine: sun4i: retain cyclic descriptors until callbacks drain
      dmaengine: sun4i: retire interrupt state before channel reuse
      dmaengine: sun4i: limit IRQ redispatch to channels needing service

 drivers/dma/sun4i-dma.c | 274 ++++++++++++++++++++++++++++--------------------
 drivers/dma/virt-dma.h  |  30 +++++-
 2 files changed, 187 insertions(+), 117 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

