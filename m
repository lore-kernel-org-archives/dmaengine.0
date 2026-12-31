Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733560;
	b=mD6wvYACf66jrUhFFN+S5SekA5WyTtazdGaQKK3CdOXp4ukSkf2bkBmUdQeP93I/ERL5
	 BP6I8E6jcvuMts0XygXzuSsAP3SBOVjC3/yMiRcYIUcBTa7oS+VRbbdPGkyM3qYLbgaKl
	 WNHU6tf6JFdBecbiZTbaU3ofH1fSTYxUVzlSN4vo6GnXvE8WDVTJSy/+ofKfLhLqJQxLU
	 tRUuyvGn3wsEKt9JyYIlwJqXbEWP0Zi4qSwQEYOPnYDIWJlyJKGoCFbC2fG6pAPMSaIQB
	 CqkmgrYdISlr4XNi+Yuz1ZFFNSIaW87uervJCGSZJxz6ORslAkUJxxYnDmfJoiB4t+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=r0Z1HFGrF4kewz86hSeyBZ4D96rdqO7ehmQCI34vsW8=;
	b=Q4lASymdQmdneW+y1evji8wUOHfRb2XylrD6Kg6hcjpVGyD7bXcel4d+UjOb1yW5hPFF
	 2zQhpfc0jLZIDov/WnrZ6oV+7VZeMWxCQRVPBW6Ya5rlOy+FuNKSO1u4zvNw4cYjtlard
	 WD5NLXH5MqRcnw1Mvv54gsgR6JuGOh8E9Rj/0LtsmPP5qmyWhlZI5k7vkXDrr6JPHHlk4
	 yjQ4O0IZBut7vF//fMyQwI5nEkEomCpEqMbJLQuYBi21fpGlWMhONEAPwzl8uO2n20cLP
	 VR4P6IySo1jcUai5MM1dIW/ZWqH1ufE9O2s6odsuVtOqgiXaWEJjuqQWdGY051KmbOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzoI06HR;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677E5606A31F
	for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 16:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 677E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzoI06HR
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8685a472b9bso2596489a34.1
        for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 08:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733559; x=1799338359; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r0Z1HFGrF4kewz86hSeyBZ4D96rdqO7ehmQCI34vsW8=;
        b=SzoI06HRavw2Ub1a/AMwKtjFa5r3qNOz2GhcaOjHA/YtDB462sCFkRw1qdMovrkEg2
         Y9KhvOtxGjOizpIOKoxbFzm6DARjzSKXIm2HA4JWKiXUbqiPmwrP5CAOks9rumjoUxAI
         3i9xlkeAm7gC1cv36Yl5uK05NCf80orMAu54GuVHxEe420oFycV+rUg4Ge/6Fx0RjAMk
         ssCRKqZd2lsAYyBve/O0xb63/ebCT8N8IU4FeyjqSItL7XWWhaOsrFAd3ysLLHA2RbPZ
         dFz0PV2x8Pc3YO43LqGuT2Db1UGuoGnuV1NgSj+Dobjoi/OUZ2n/jB0iQ1JVl6t++Lug
         LMFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733559; x=1799338359;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r0Z1HFGrF4kewz86hSeyBZ4D96rdqO7ehmQCI34vsW8=;
        b=Z2410KHuSAax0g41/ys/AOopwqakHR86a/S3OuYH0UYg6pQ225v+8X3BmSdpBRRAIJ
         /BdgBEaeMNHVN9b986hbcTcGKP7X7MRhgjRi8/TFEr9gizaQROC4yqnsaWLp9UQ+Q4mE
         b4zt5g9mreZnj+CFzsplShoGe5ilOVoQ6A9KuI9+QncS7sv+Ng4IrnkadjNIkMSePgw+
         Vmm5JtbqpmpgB70Xg5S94qziTzI7E589UCFIDJDR6K+WCz9Ny0XNzYmwMVXZQBAAjvHJ
         nXPNyGLzBr4EryUwXlzMHAq2bPeOr8SZX/P6VVTteEBEv4p9Eupm0gxCg4dbddj4jUmR
         sLKA==
X-Gm-Message-State: AB4q+uEXcWtFOlj7ZAjAX53SFVA9MKhTd5hIBpsFoeWssW7/meyJUu+7
	bpV11GmHTZCfeQByS07axCEYTWS5LZRmB+SZ7FYhalg/aLJXlQ65uy1eDvl2qA==
X-Gm-Gg: AZFdTZedu7+FsP/fk/qsOYtcxg0JIkXMVz5qJG3V70chnAlLYQbC/WrzKiP13846vDe
	fqOmDALJDUcdPEqqa9ThCWXKIh5h23YXZ8GUM1ZRrXQ8HtxwPjQIK2AzHP6gS/i+gr+aMxGLyRA
	/z3/IjMoNbg5cadlXS9c+qIX8ITepE3iIqpasiNzRqIVXz79A/ubaOQh6W0bhzNoOMJ/eCrbVtt
	6zD9EF9P7+27YLOnKPe2RUZ3W5JCsqrTBnFz4juX5fkVglmK59o05bL0Op9L8sWgveAAhDmda4o
	+4++SBXJg9fUV3xFl42uo3/XjAPfyKxBG1MFuLFWHizzL6Hz+iavBVmV35ClM990bubnadUG/Vo
	DpLYuMGy7gvWTXa7rS+vhh39lT+sI0IjDyk3R2GWwYqAv5vboEnsYIwwY1rNa2PQtijpf8h9vZq
	BMVxQMlQ64cbV1vpbKtDZQy222fHvNy90Glgwq+j3bzEVHH+rGzoZAEATk/M9P5lzheh6zDiDw+
	V1acqosmTH8is6c4AW7GX5mSJ1TZYG6shq3TEmsvg2vVRBaw2r12871CBheOC9cWJn0l192vZ6c
	Yt6QeBwT8gZ9pzGT1dOV2Sk0CYFD+vNSjkTmBWktJUoUqOjBMyFbZKxlVID1JoEJGP2+gE1bJAm
	amJ3o9jEwVSVIoeg2FOQuolhoa7y23IFxQjfsWvSnXXayMWEhHNOSSNexRkWJUzKKzc1uwtDkAu
	EgNjUc6q4+yT4SHz/F4Xq3fkQ49ltjVnyt9dzhtRyLU6wbSdG6t6Va5sbU1XCnc50SlpXb7j16s
	U8D8Zs0Se/sqjb3a98nor9/BA==
X-Received: by 2002:a05:6820:1509:b0:73c:4ac4:7f05 with SMTP id 006d021491bc7-73c4ac48017mr20023047eaf.27.1798733559302;
        Thu, 31 Dec 2026 08:12:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v7 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Thu, 31 Dec 2026 09:12:29 -0700
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOy0rEMBQG4FcZsjaS28llVr6HuMjlZCbai7S1K
 EPf3XRcWOqmQiD8cPj+/0ZGHAqO5Hy6kQHnMpa+q8E8nEi8+u6CtKSaiWBCc84kHT9CW6b6dar
 Q1HoafdMEH99oUzJOpUU6cxo0d4JpFozOpFrvA+byee95fvnJFXrFOK34enEt49QPX/chM1/v/
 ttZH6cqgmcaJGcqP11aX5rH2Ldk7ZzFRuVwVBWU0RxMEmANE9nuVblV3VFVVlU6CR4z2BTcXlW
 /qji+VVUVDfeA4K1zaq/CVj28FapqsjbJOS0U+7NVb1Rhj6q6qjyBRWVNkMxv1WVZvgHID7S9m
 gIAAA==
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
Changes in v7:
- Retain cyclic descriptors in the sun4i caller with vchan_terminate_vdesc(),
  leaving descriptor collection to the shared virt-dma helper.
- Add the Fixes tag for the termination waiter-stall fix.
- Stop waiter redispatch when the matching physical-channel pool is full,
  retaining unvisited waiters while still completing retired cookies.
- Preserve ascending channel order between waiters and completed owners.
- Remove canceled waiters from both pools, including on resource release,
  and recheck snapshot entries across cancellation and pool reassignment.
- Serialize OF endpoint and pool assignment with snapshot dispatch.
- Skip shared waiter cleanup when no issued descriptor remains, including
  termination after a completed transfer and idle resource release.
- Snapshot waiters in the retirement critical section, avoiding additional
  device-lock acquisitions when no waiter needs service.
- Skip the mitigation enable-register read when no IRQ status is pending.
- Explain the shared-IRQ latency cost of half-transfer locking.
- Link to v6: https://patch.msgid.link/20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com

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

 drivers/dma/sun4i-dma.c | 353 +++++++++++++++++++++++++++++++-----------------
 drivers/dma/virt-dma.h  |  28 +++-
 2 files changed, 257 insertions(+), 124 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

