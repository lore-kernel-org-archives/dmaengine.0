Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398756;
	b=5KZHXQCVYfgTlzTYCdVzkN6S/vCCQ6rBySSYO4DaFkLvr/8+RVjtEZ/kfYksW1sVOoCf
	 D+bQpGwn575pYg3LckTqQ7AgUjSZAm5mx8Y+s1a8dwDd2xI6FDviK/t9AL0fHtnheimzR
	 fuTWzSA9sbRz1TCRGN9O6DzhIovVW5d50c3B2IJkWNrK+SAZd7Aih5+67mFTT6Aq0ZqFI
	 2lX5i3pCIbXCLKGE+bHeAXFFFgqP3WY/X52liEefnku8e4T+umXGmLfH3Kgf39xKNUwwm
	 878WMRKC+AFm/0rh4ETPH97m3qwJ4Cj6wbLc9bOyZbRClIHbCnU4QUr/jyErsdqUSUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=QPx7/2yjTPh8g9kwKr8rarqSebAwtXKgYGaUY+5nntU=;
	b=qk2t5tjaS9Jo2LK61p9jJzNks7sxowiiN39boIFWP8Bqoj2vd14ShXW2JDlSguue7hyS
	 J1apwhz9HVwMRdNubZq+Jwd5gdNxpl/9dvkUStI6bGWiyA7yt++krAiTeX0co5NOReMlW
	 tWU1iPREQ/3ascFe6OfVqC+il/rgtA2XpYiAcgOChFS1yOKZUNdqeQ7ZoguTSBEspXqaz
	 nsfYgDYnB94+MXAu2xOrRHvfTsIsBfKfWS7Q8ixbOUDput10iQRGepsQp00zQsaYiec5v
	 PU9CzRQH9YGgdnpunTNYzzUqA2B6GP4SKOhvKjIvmD0qXO6wVbjcMyKJEBZE7WFlDHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFK9XHrG;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D2A606A31F
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 05:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9D2A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFK9XHrG
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8479f46ecd8so686358a34.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 21:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398754; x=1798003554; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QPx7/2yjTPh8g9kwKr8rarqSebAwtXKgYGaUY+5nntU=;
        b=tFK9XHrGhQ5pEdJu7Hk8TsgD1psk2Bq2Ht5+ithKG+P6mgOvXZJ/ZKYXg8vGh3zb5v
         3fi/rVIZcmGu2tbeQaifRROOJT25nqO7A9129ERDlBbxVeswz7DuGixfIYGgh+noFBcW
         d9d48DWnjZDkew+zWbfOYGS8DpwFbQRuJLsM4vuIR2/1N5HK+pKl/PrnFZkBgzfJ5Ozv
         kNFNRW0KX9Nwm9FeGyhxI176MK8cokbmwz1C2DTGz4dr7xoENFb6YLiMOtvmtjFGV2jk
         JUVTS42z8PsYG50Z+3C8ynZYmZ+h++ZWFlsjNYwmf8P4Oz8bcWud8EFaQ4onhsQls4HL
         w78A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398754; x=1798003554;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QPx7/2yjTPh8g9kwKr8rarqSebAwtXKgYGaUY+5nntU=;
        b=Xhzbt/ix5nDh3nBROCe/gkjlW92r/xIRmpskaKBoRSI6yhLvcvuG/4TYIoCh8koYOR
         9DY/rt8pV/fqLvEui9lWMNDeY1OWE+P4qQxnVZD4oyLTslEOnZYCNlNaFWWpuVozavUq
         RQI/8imOhing0ehHVDRTWfxhZctVuT7dcPPKpKrWb/TJQ8x4w5I420g/TqlDXR1NhqT1
         RU9gvsSgTRQCPrF7ME9LX0O0ihFr3RcomYYeykprojlZRKcmNU6MEMLa6kmp3wf0LMl3
         p4Ju8BGHHcxU0IUpo3Unel6xvm7TCR7+yaaA89A9LO/I1OQQPwObCNOCc35D7ochgRU+
         TEDg==
X-Forwarded-Encrypted: i=1; AL+hErGW6Jc9EPSXUPzCpwQTeVW6SWHWdtaIGYm2VKlqiJdvW2fRevtw+nS8lZ0P+77teMVCeqmeswyy2Yw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSMjvIZOaWrVGukkzVqeqpCF1srqs5OlzttP8ms88RZc8r6qhN
	cF2+WxMMfUNZHL4MRHCmTDwURILfPbZYbQtP12kpZMw5QrKKV6nM996x
X-Gm-Gg: AZFdTZd9/8AOwuFez38DwAgTfLbEoLXj/DgkRJOo5tQx57KYQggQAuLc87aGJL0A45e
	STm5fMdo58w6bdzTSRLlA+CI5zFP8Twd4jqSc2AByShaqIQ4+cIsILH1yg30ZdLI5hyBYXOfvMf
	UyQsISOBpljD0FjMJPa4K2Srl9FwA6yXdYoJ5e1AWjswU9zpk+QjhqqYgrGb24TJQtWr/oujKOO
	J95Ni8gscE41GH0ACWqQ04UdL5Cdas/cMCsUQ56NHv4/oyudS3D9Is4Fj7T/lv9YUVDOBFHS1zQ
	dFfQKvi/y1jUbJtQsk+CI9bFdVyfbn7pmqYbEKB1o8wpvv4NDiqNKnjlXptMoV3nPihc9bXkVBv
	F66ymC7NIJo+XXWox4Mzp37Py8ltuQZhlEA2gLgcn4jpLeUeC5keJj+2+NQY3rXwpiMYVoxuRtR
	G3DST5AU+D3PkoPxGncfdotY6BryRimPf6DmFyGU6+xVT46apsk8/jDKsyFC3i1tdZq+yZtwUm/
	sJQjdmDtpsarL11EXYehlNppDvW+l99y41RyCHSKmmB0WnmzdclvG3yeu9eXyNEua+X2+ncFWV4
	iVdUeHZhZOKIf9FOghFaGXhyu2o8jYIthOehezSLmTSMaWK04gkl996BaOcxrN5hv9JAOXynKEE
	8pQdlh6o7tWSpX2zOcSdjMDObbpAIt4BJtjCPksilS4DpHGuz6ScRTAjkRvMAk6sNIs+sA2Dy3d
	M7k5g8plfC8/UmbLtAYMuJwudCmp0Rwbi3cac0Raly8twEqypkVeb5ebyuNVkccJ5O/x8TEh2Hv
	OLU
X-Received: by 2002:a05:6830:4407:b0:844:4959:e856 with SMTP id 46e09a7af769-8661cc46f0emr1029474a34.11.1797398754439;
        Tue, 15 Dec 2026 21:25:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:25:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v10 0/9] dmaengine: dw-axi-dmac: fix termination and pause
 acknowledgment
Date: Tue, 15 Dec 2026 22:24:52 -0700
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43T24rbMBAG4FcJvl61Gp2Vq75H6YWkGW1UmsPaT
 rpl2XfvOKEgDMUB30iWPg3M/B/DRGOjadjvPoaRbm1q5xMvQL7shnJIp1cSDXljUFI5ABnEdM3
 HNgv8LdJ7E3hMYprPF3FJ14nEDUSJugJ558HFgZXLSLW935/4/uOxZuInlXlhlxM58c08plM5L
 Ft8YKS3r/97QC5XDo33xj/3sm+w0M8XyJ8UxQQqECkSmW+vx9R+fSnn47AUeFO9F7c9xZ4zCdn
 E6qNee7rzQG57mj1tK9acQnaAa8/0ntr2zOJRLspkZTTmtWd7T297lr1glU7KZ+tDWHuu9+y25
 9jLJSuNPDdSxbXne89ve549tFVpGVNFr9Ze6L0n+hvYq4F8JSdtNGXtxc5TT/Q3smdCyjZE7q6
 j3vt8+ReAK2dxfsTmkRD+z+5+x2XUGtCi87ZI4IHLsUoLCFyeRTQpeauMuYcvzeXACd7vnA8Iw
 cVQggPFk28TxVQIpcECAWq2CKl4LuHzL+tCX7EWBAAA
X-Change-ID: 20261108-submit-dw-axi-dma-stop-pause-v1-c93f1e767169
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sergey Khimich <serghox@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Baruch Siach <baruch@tkos.co.il>
Cc: Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org, Frank Li <Frank.Li@nxp.com>, 
 Wang YuWei <1973615295@qq.com>
X-Mailer: b4 0.17-dev

Keep cyclic mode in each descriptor so failed preparation and queued
work cannot change the completion handling of another transfer.

Use the layout-aware channel enable check during termination and retain
transfer resources when the channel does not stop. Preserve suspension
status for the pause and resume paths, including acknowledgments that
arrive after a polling timeout or during another channel's interrupt.

Keep a pending pause across cyclic segment completion and resume the
segment only after the client releases the pause. Track the active
descriptor until completion so queued work cannot reissue it while its
interrupt is pending.

Retain terminated descriptors until their callbacks have drained, including
cyclic descriptors that error handling has moved to the completed list.
Serialize interrupt status collection with channel reuse so an old event
cannot complete a replacement transfer.

Require at least one IRQ before registering the controller. Keep shared
IRQ handlers out of uninitialized or suspended hardware, and drain them
before disabling clocks or removing channel devices.

This series uses the virt-dma helper from patch 1/8 of the sun4i DMA
v4 series [0]. It leaves descriptors that a client has prepared but not
submitted available for later use.

[0] https://lore.kernel.org/r/20261215-submit-sun4i-dma-callback-lifetime-v1-v4-1-e71a5e5a8994@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v10:
- Rebase on dmaengine/fixes and use the sun4i v4 virt-dma helper in
  patch 6, keeping all retired descriptors until synchronization.
- Collect Frank Li's Reviewed-by for the pending pause fix.
- Link to v9: https://patch.msgid.link/20261120-submit-dw-axi-dma-stop-pause-v1-v9-0-48ab58961d6e@gmail.com

Changes in v9:
- Use v3 of the virt-dma prerequisite to preserve prepared descriptors
  across termination, following Frank's review.
- Explain why leaving suspend status pending does not assert the IRQ
  and why runtime PM alone cannot guard the handler during probe.
- Rebase on dmaengine/fixes at d460a02aa0ac.
- Link to v8: https://patch.msgid.link/20261119-submit-dw-axi-dma-stop-pause-v1-v8-0-f8e7fe60594c@gmail.com

Changes in v8:
- Use read_poll_timeout_atomic() for stop and suspend polling and a
  scoped IRQ-save guard during termination, following Frank's review.
- Propagate deferred IRQ discovery and reject controllers without IRQs
  before registering their DMA channels.
- Keep controller interrupts masked until DMA registration completes.
  Serialize the hardware mask with handler admission and rearming across
  power transitions, following Sashiko's review of v7 patch 8.
- Leave a suspended controller powered down on removal.
- Link to v7: https://patch.msgid.link/20261117-submit-dw-axi-dma-stop-pause-v1-v7-0-d5f2309afd72@gmail.com

Changes in v7:
- Guard shared interrupts until hardware and channel registration are ready,
  following Sashiko's review, and hold an active runtime PM reference while
  handling them.
- Balance probe/removal power references and drain handlers before clock
  shutdown, including forced system suspend.
- Link to v6: https://patch.msgid.link/20261115-submit-dw-axi-dma-stop-pause-v1-v6-0-bcb23d1e7029@gmail.com

Changes in v6:
- Retain descriptors through callback synchronization using the posted
  virt-dma helper, covering pending, executing and error-completed cyclic
  callbacks raised in Mitch's follow-up.
- Serialize interrupt status collection with channel reuse and clear old
  completion and error status after successful termination.
- Link to v5: https://patch.msgid.link/20261113-submit-dw-axi-dma-stop-pause-v1-v5-0-8523a27b5788@gmail.com

Changes in v5:
- Use a positive enabled-channel condition in the suspend-status helper,
  following Andy's review.
- Initialize the resume result immediately before its first use.
- Separate the lock-protected channel bitfields from the preceding fields.
- Link to v4: https://patch.msgid.link/20261112-submit-dw-axi-dma-stop-pause-v1-v4-0-3ebc24b243db@gmail.com

Changes in v4:
- Add a preparatory fix for cyclic mode leaking between transfers,
  following Sashiko's review. Store the mode in each descriptor so
  failed preparation, error recovery and queued work cannot change
  another transfer's completion handling.
- Link to v3: https://patch.msgid.link/20261110-submit-dw-axi-dma-stop-pause-v1-v3-0-35fdfba8b61d@gmail.com

Changes in v3:
- Wrap the atomic polling calls by argument group and correct their
  continuation indentation, following Andy's review.
- Move the termination return-value check simplification into the
  channel-enable polling patch.
- Separate the pause-loop conversion to atomic polling from the
  pending-request and cyclic-restart changes.
- Annotate the suspend-wait helper with its channel-lock requirement.
- Pack the lock-protected flags into existing padding while keeping
  cyclic separately writable, following Andy's review.
- Link to v2: https://patch.msgid.link/20261109-submit-dw-axi-dma-stop-pause-v1-v2-0-64adc48df793@gmail.com

Changes in v2:
- Use readx_poll_timeout_atomic() for the single-argument status helpers
  and express the termination polling interval and timeout in milliseconds,
  following Andy's review.
- Track pending suspend requests separately from confirmed suspension so
  resume can handle acknowledgments received after a pause timeout.
- Use the atomic polling helper, including its final status check, and
  report -EAGAIN if resume cannot yet cancel a pending suspend request.
- Defer cyclic restart while paused and track the active descriptor until
  completion, preventing resume or issue_pending from reissuing it.
- Reset pause state on successful termination and channel allocation;
  clear stale status when starting a new descriptor.
- Link to v1: https://patch.msgid.link/20261108-submit-dw-axi-dma-stop-pause-v1-v1-0-c48ec19e9ee4@gmail.com

---
James Hilliard (9):
      dmaengine: dw-axi-dmac: keep cyclic mode in the descriptor
      dmaengine: dw-axi-dmac: poll the correct enable bit during termination
      dmaengine: dw-axi-dmac: retain descriptors when termination times out
      dmaengine: dw-axi-dmac: use atomic polling for suspend acknowledgment
      dmaengine: dw-axi-dmac: preserve pending pause requests
      dmaengine: dw-axi-dmac: retain descriptors until callbacks drain
      dmaengine: dw-axi-dmac: serialize interrupt status with channel reuse
      dmaengine: dw-axi-dmac: require an IRQ before registering the controller
      dmaengine: dw-axi-dmac: guard shared IRQs across the controller lifetime

 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 317 +++++++++++++++++--------
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h          |  13 +-
 2 files changed, 224 insertions(+), 106 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261108-submit-dw-axi-dma-stop-pause-v1-c93f1e767169
prerequisite-patch-id: 678d18698c861219e5ae9aced04dc181fb5d1ac7

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

