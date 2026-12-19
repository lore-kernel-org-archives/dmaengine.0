Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664998;
	b=wUwTtqstT8O3GoLSFQK58t6RyQ7YQsnzxjUVDZ066EjlOvb7EZQykGnzJbTlzu0m1qjO
	 X4Upkz1ZpAGnbqOXAyobIh3TuyCcvuTqhaPIArO63HvsaL7PrqaMeV7RHBTmBaJTTePBY
	 HvXqaF8tnIO3DLM4fo25s564bfJFnJ6fO2/gO3YhX/oxwY/LZMv5LvH/7ErnODcJLTG4y
	 8VZ4lNqH5SGF25/l92XcWuj2hls5xGXthgH5POW0n/JjMUWiq4Q5ME/RxMR/zBTWaoAcS
	 Q3sI0klnYMSo19+EtUFTFViMqbCYb7Wn0fI4n19VUnvmZVR2w5ZOYN99sPzmGeRVafg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=6aixAiZSl9+YHAbfI5qaNyhKedF6DZQRLOllJ6yb1vw=;
	b=4NJMPa63r93sy4CLKITJfwCzWamOOuP0JUMdeowkae0OVohsDCZh2F7ZHmPQxjtAojtr
	 paYB2b7aGrVmDXros45KDDM/JRa8P5e9xgSo8XleIRPALLFuia5LfjsLM3vDB84R7FfnP
	 VgrKee/94KN0bkJp/lZ2b5AwP3oML/g9zXZUS5DO73SBhFe0qB7v3tAGU/evvIG0zvD5u
	 Gzkxp+6d3Gzp2KOliyjc/JZV+a6Hcpw1ZHQVP+UVscyK4ukNnT/AOOk32tIIjM5yUpLFT
	 zfa/JQuf9kqmAewjxbr3/fNO2hTx4Po3SsYc6X3dGvsqdJrRwYWN38vvbFjYsLAAc+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpH4Akcz;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5174606A32F
	for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 07:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5174606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpH4Akcz
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8479f46ecd8so1171877a34.0
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 23:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664997; x=1798269797; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6aixAiZSl9+YHAbfI5qaNyhKedF6DZQRLOllJ6yb1vw=;
        b=WpH4AkczvzpzlLtdoutfO2OIWMydnC0aWKcuwzz75Y+Hz8FrzvCp/6Lkqe43cHj1Vo
         aoK/Hmf5jVs59vkSlFM4J55Q0CXTUHSw0yGVH9zsMoNBwketJAsT+aNSYaYgDtmxZPE3
         gRMR6d3rf1+0MNb0+NLVk44prxJg5Ur0yWKLi7CLyjjBI+SRbtMx1aX63r6nZNA8BnCu
         /+ChAfgjTcQdAShBby1THgkrlN6xlr8nmr9Ju2Nv0Vv7bG/ioEYhnUhxI7TWWhh6SKWd
         8v/C7LPjpkoieiEjIKZT0h4u2etpTZ/SfyFXy56oBFebtDcVeB8l2v54Q60pdQcMwL/X
         hV1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664997; x=1798269797;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6aixAiZSl9+YHAbfI5qaNyhKedF6DZQRLOllJ6yb1vw=;
        b=y2aUK+s/f1+uja5Jh/EH/TZpZztEe7C74L/O/eeigs2gRwjfvQkrKMTEW99nsz7/Rb
         I03GzYQOkNCm9vdacSVpvD5Sn6ntMGix3aCZnS88hS1EVeT1xoCnpOVEgUc3YOqE+C2k
         apHMlQCEcOe54c8v0bND0R5zWPQUrpDZEDs96ujsy4TgH9zXATii3DQ/TB1BN8CG0BJt
         FhacvH6YKSNuQAgpNGLK8g7Ut39UQoSwPwf2oCDCHa/gPM3PMp3byhr9mzwqnNHuiD4n
         ilYUkF4r1IXTQbkx/IagDZxfJ2jk7L0s/ucubf94eCuAk8Q6PLq1d810COIkJbQ7kBOj
         onqg==
X-Gm-Message-State: AB4q+uHzLp6n6TJI3dRCpi9RGyZJyrpuVVQV4c7BS3zpFO99i0cu4VZQ
	3/RYS7qMbUu9ZpRl65nkkRX6/PFAYZTchrUc+U4D1YqsGhTbfsAtg3wj
X-Gm-Gg: AZFdTZffNb+NWQiLISRYYA+xWWbmWP+BlPB3QO91ok2PWSCmHx/+mhs2o9Lf9uoIwtl
	u85qPcMoqJZ5E+piWT1yZun8pDw6ev6xu4B/CLTZB//Ue8NdHuK+KfX+UrrG049kIUxwB5EGavc
	rwg4si9bjOzzg4mT4Z5b+4j/OPMVig8AJh4DBHXBBEfNnMfWowPs0S0T0ZkWW4mVzCu865idMBH
	l2J3u0rz85EV6x+5F5bScAwe0CsGlZ1yWC6+UlHnByv8m1bf2p9PkYwDldUhqYZ0KFVpfB1GYlB
	WySURM+Kv0DfT3V/EXujNUsGQ9rlSeQY6fR4zoilcFk7Nb706ZgzCjtgCWAlPRbOnSxswnOuV0H
	AbbFTh/zJC68ktWvM5cPI4K7jMgUwCq3CPapQKCHyCnHVAbQYZgd66n1HQbcQxmPy4nhZJ6BPN4
	PQNceT06kq4UlpgHyp4OmsWqqs6roI6jwEHCo7EGxvZBNtwzEDldc47aYxNC1htzqMX1Z26Ku/q
	D47ytRbhW9kvMK2hJtMSmd2J2Q+ghAeUadwK7Xc47RmSA1xPr961u3u2/1CQruDp8GOokreMt08
	8QQcWA+P2rFj420XSo2WgrsY5kP/0dQth6KEob8ZO9VD1AQgHVHn/c+hI5PMjwLjB4QL8VLrRhk
	hU3/yJ/9yNHAdteLSjduPqvbrHz+Nx0Q1EtoJbOIxRKS/3zBv5wqrrBr6GiTB0qFEG8AAGtWPmM
	rynus+1iJFI7PnTkgGZ9Hj5REswHJtAR6YkC7ZiHNRLYklIeLX6jBJtuIU5+0MhI9HHaNM5hXw8
	dg=
X-Received: by 2002:a05:6830:3149:b0:864:5046:a412 with SMTP id 46e09a7af769-8664e5a36dcmr373500a34.10.1797664996682;
        Fri, 18 Dec 2026 23:23:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Sat, 19 Dec 2026 00:23:05 -0700
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOz0rEMBAG8FdZcnYk/9t48j3EQ5JOdkebVppal
 KXvbroeLHuqMDB8MPy+ubKCE2FhT6crm3ChQuNQg3k4sXjxwxmBupqZ5NIKwRWUz5BprmvQBF3
 2EH3fBx/foaeEM2WERUCwwklueWhsYtX6mDDR163n5fU3V+gN47zh28WFyjxO37dHFrHd/bezj
 gAdjefWKMF1ej5nT/1jHDPbOhe5U4U5qkrgkELTSdM2XKb2XlV71R1VVVWVU8ZjMm0X3L2q/1R
 5/FddVWyEN2h865zeq+u6/gBe3lyF7gEAAA==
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

 drivers/dma/sun4i-dma.c | 256 ++++++++++++++++++++++++++----------------------
 drivers/dma/virt-dma.h  |  30 +++++-
 2 files changed, 170 insertions(+), 116 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

