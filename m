Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375352;
	b=37HzRljPxgX1m07XFPULbMEe0iLXW6wkSRdVbUkmOq9XDShFSfqpGBje/1ncA34Kmnt0
	 +bG24ITaNHphF0BhMX7OdPMl/zouzakOO3FP0wo5DEjob/33fSGSismbzzcLo6dhwG2nh
	 gXT091SgB/znmHs4fdvLoYYVcxe4BaVXK4g8QYrNPI5vZKD8ajPooL+gewFZNrxesxylR
	 ULwOHbarS2GDs/Kc0Kk/A5jHSrCwd7pDWvV6PuHR+5MYQJqpEoyvm5k/nlapnHvYdvkkG
	 mS+jf+v0Oz2Kjea9A+Fu5fmT+KyZQXHoxk7dOt2L2gfYdnCt4PBTqXFp88YK7g9Eaeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=5DsPJa1Rvk5MI5vTADMuznCu8ghRj6RdQWtEPG+baas=;
	b=3LB1r2nhmNIZrDVApin3WuMMd3btyIK0B+uVlNahJbn/ZgnUKVOVFyIOX4oRMuv+plkX
	 aZxTHq05OcmglkLl27Jc0+cxSZllgLikOmmaQx6NgFH0b1V17y5x9Nrt/dN/JVJ6swvBL
	 EwlW4gxWKHgIzoLiyD0R7r1xADKHYg5AV2N7jj1EcQ/viNU/CLphehnnE86lLtMGhzbvj
	 Y15PRE2ok2NudW/huzjHXq579zhG0YrjoiP/TQDzET+Jgi3pTzCFXV9QJ+s8eP1x/ZrYB
	 TD7o+a9dki5nMNkDXSLBuxggUtHC4o1PvCIA3ZaRrlNlqyS774mLghyXevA2ydb2goA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUrgZefU;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5DE606A32E
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 22:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C5DE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUrgZefU
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-57297329b3eso790853b6e.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 14:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375350; x=1797980150; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5DsPJa1Rvk5MI5vTADMuznCu8ghRj6RdQWtEPG+baas=;
        b=uUrgZefUkV7T53yGIBKoxbj6KR5GMl56WTDpJuVdtUv0Egmy6rNDaLyDcMlV54hELE
         DAJnDSs8RZOcs1uF1NnJNYGv+qRzdDo2nrmO9Y3Lr8Y0fLSKxsxCynzkfCYA2iJeJvaz
         ba6Pgq0DuMfQHqkr8rU/fjod6EjoOc1VUtUiLpHMIK5evwahP3Pbw3TMXUVcP//bsWYm
         frlwr2bqhdJ0gB5//TMjgQK3EUAZ4uD11ikLQQA7oIuuUrR77H7mtHJ7YklfQ+jyxytf
         clyPrVG/cNx2hMxOQAOwFDCzLTjd5WMeNwyGJIX6itDpFIDxicm0Izc5pNyq6kLYRjnx
         jLZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375350; x=1797980150;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5DsPJa1Rvk5MI5vTADMuznCu8ghRj6RdQWtEPG+baas=;
        b=13nJx6PDbrDsnHUBraiNbiIFtAajXH6mwQnKxc6WCqLi5MjBlXTnRQ14jGE1/7MgXh
         ZWEAdvfS4kmboV3hJG8aqSuSiV5sJ6xsvJkg5dpSR+2vckX6Y+vdSgW8YOz7mKS2w4PB
         MfsS1OanXMaKP4bCnwko8LLCtgB/w5GcSWPiXO4FZBPugBiz0t+q0FYi9eMnWRPPbEqU
         bJX2erw7QzRFj1tftJr72ucxLUipZFrDhoya3fbqNQAlAi6njMoAPaTuE2btiopzGUMg
         HW6KQVnp6uurETiFnHkGEUx0sTF/157M93hlbw9bn/ioJY72//X+pErMhhgHsl34E+fU
         6uGg==
X-Gm-Message-State: AB4q+uHC+pwZA8CEgHlUukNigRH0uuhormXC6iKoEJV5tAeUmfR1W/sO
	usxpcpAlu3Q6gAXEYwz5VQWvJGAYKbZCPHEGFUdUhlELsf5fGfFokJ51
X-Gm-Gg: AZFdTZdroxt+Rf+G90dHSG6qJxioMWTc2UDvL3y0rSmDHZVVSaxVx+zaE1ftoWT/aac
	3NGkselLDiSM2Z0q2QR9uWejkjXp8s8Yj5y9B/ihFmx/VOCOrDlcHU7plZ13oAhah1JTs8I0exB
	SYtvfcPvsmxtxrBuqRv5xaVS3srL1n5QY0g0hfe9AUxY+sGOAhyqpWsIPMUBpm7Xy+8K9qxSLyr
	ahm0dpuzWKY5zF0gwCTVo86L2nSZQJNA9oMRXvmysf0HKR+YSE0CgoenbFV9UqAwZIF3RqiSWis
	RNy6a9aJx0+D57JoL8RmXqIwHZuGwRcaqOP+iE9oU/2eIs8QmtaMZPABPFF4w5DkhAUtaWJpj0E
	fDAdyg084TG9ZeEEaBhb0Eq20FrdkbPNJPodjxryBmxWuTFnnXKz3rJVcxFhyanDE3A168d4o10
	ji+1STE8ZbZLmEoJ0RQAc6gXN4E4Ks7yyZ6xtDuQoL6BotFZCKQSZP8RzLC+LlBrv+k8kXLizyn
	J66/7yqBgp6MjewjnWVOi6rXPfdSbcVm4SP8I/lYw8uF2KFtiP8kLLDqPzwUW6obDl+gXq3QTw0
	R696USKNyV+jFMJDbWSZ7gC3/1Gg3377o3x/Wig4P2F7GqpuUvkG+jJBWVPFKDzoBw9CV870Ezh
	Ys3/0UybEZT5XzmSzsKomQ31j/xjAzLE/0NhvHWrYf6ZWjxz8jL0iDfRA2Uwx5N5truN1HMDetO
	OS2qk1kCoSNRMf0kY4fTHvN1Hz9T41SyCcS+tyaoLDRHxOGgWKcBUjQ0qKzBk6dLTXYDrJbKTGx
	UWP7A==
X-Received: by 2002:a05:6808:150a:b0:4c4:c7cc:f8ee with SMTP id 5614622812f47-5824257400dmr258752b6e.13.1797375349717;
        Tue, 15 Dec 2026 14:55:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Tue, 15 Dec 2026 15:55:39 -0700
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOz4qDMBAG8FeRnDtL/pioe+p7lB6SOKmzNboYK
 y3Fd9/YvcieujAwfDD8vnmyhBNhYp/Fk024UKJxyKE8FMx3drggUJszk1waIbiCdHOR5ryGkqC
 NFrzte2f9FXoKOFNEWAQ4IxrJDXeVCSxb3xMGur96TuffnKEv9POGbxcdpXmcHq9HFrHd/bczj
 4DSa8uNVoKX4XiJlvoPP0a2dS5ypwr9riqBQ3BVK3VdcRnqv6raq827qsqqapS2GHTdumavruv
 6A9eknpyYAQAA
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
the active transfer's hardware byte count.

Patch 1 adds a virt-dma helper for callback-safe descriptor retirement.
Patch 2 marks the lockless physical-channel owner lookup. Patches 3
and 4 correct queued-transfer residue and keep cyclic position queries
short under the channel lock. Patch 5 serializes interrupt handling with
termination. Patch 6 drains cyclic callbacks before reclaiming their
descriptors. Patch 7 retires interrupt state before channel reuse.
Patch 8 limits IRQ redispatch to completed channels and those waiting
for a physical channel.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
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

 drivers/dma/sun4i-dma.c | 241 +++++++++++++++++++++++++-----------------------
 drivers/dma/virt-dma.h  |  28 +++++-
 2 files changed, 153 insertions(+), 116 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

