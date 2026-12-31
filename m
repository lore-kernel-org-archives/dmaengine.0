Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720646;
	b=iaPpfEJwbPTnxV23k455TqF+Crccpfv9Y7BgAlWqTOHyOouOrK/EUQUoaeowwA80njix
	 he79dkyLP36eaPoe9IeKrjc38nQXOB3ZOjVGadird27Z/40DIA0x/tyinF/xxnQ6k5ZJ0
	 +eIgOHKghwe88fnLj40Sq1eT4VbxMFrdFUAffoLNX4JxoSeGOhVUucPOMGCQ/5UIawc3h
	 e1t8uVuc5MdjzkgwywkOlN2iaroLBBPDTw/o83unA9usXhoaCc6UY4Z3yIQepmL3TQKzZ
	 0vya9L5Lt3TKXKEYhyelnKqaGweojEyWN1RxfP27wEuzdgevG39+yufE3o05G0Crhig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9bEqhEG0ReLkNp4q4JV1/G5tE1wWuHxXz9h2vB+bPzE=;
	b=pEc1sH8lA4/3mEBwDMQtssi43OoIHUxTsc7A9rY78S7AAHd2uH+9immi6WVmOOOPcIAy
	 o9n/DUBU8uMCV6xWptLBJ1SSG+fpXvm/zy2oOhuiI/NcIyefwnHGrhHrQfoTcVoYQcbsv
	 jCq8krUgigY3DDMlLQY9atZcBB6GxNh/cf8KBY0Xnimbivd/daW986iiLDx5uAXqXO0lO
	 vHg5KoDxcg+2UEM3tA5aa/SsS1EJg8kHEXt9+H+yzUPBNhL3W6MSZQYtkpqnlRauS2F27
	 dCY9lie/omc5Lzybt7/me2w0RtnO/ZjG+chHRGLJbZn0Q097O0r9Q5K5FEfs1W8E8HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xqh6hx5Y;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4C3606A31F
	for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 12:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A4C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xqh6hx5Y
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4efda21ee5aso6297348f8f.0
        for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 04:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798720643; x=1799325443; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9bEqhEG0ReLkNp4q4JV1/G5tE1wWuHxXz9h2vB+bPzE=;
        b=Xqh6hx5YN3nUJXMk2S16mlzcWFJJ8DSZPA8I3VAKe7pGCgvfWSGXjPvgAQW4ejSdc5
         GuhIb2MSjHO5iyhvftjZaNhgQPcUFo4UlquuhdfyD6/hIS2hP/hOrgb5Dyi/L0xrG4Vd
         koQy9Aeu9dXgSLEbH8vQk2Qx51gEhocAEIITgzs2Q1blpWuLRwCDRszSGsc01X23uCvn
         4cpq8M8z0K+IQ1nQARomACDSXrZau85zYf6gX1Fs7ES5ipv5TkaHwtaUrAn9IPnL55nB
         EwDnisi4e2cRTmsehXmV4yQVJNrphQYfCQHxFaZvbTbxuvvVE6eWltlwYrriPJx5uRX7
         WM6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720643; x=1799325443;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9bEqhEG0ReLkNp4q4JV1/G5tE1wWuHxXz9h2vB+bPzE=;
        b=tFB6ukE49Ptdt5bvhlAM7YkeTsq2mwvouG7HAlKRp6vQJiQSg2wguRF7iV8/g5A5te
         vo3N/zpXPN9WsDBjieVYS4SJNo3f2I5ol+PseKm9wypSwctUkRXPRat+RI25vX9TWZnV
         duRk7WLU/EyK6uMOm7GNhnSLD56sFIe+nocPI/Wyvi8rhMKUA1XFdU0Q64h1KSdCP7yP
         FEnPZ3ZydwXdqmTrJGJz6BoxQnorOM0bWbjQ4gDRLEizqBiLWTyFVbgYDBrXRMiDVhPj
         GuT39mUY7F4/iiwqBNrx6o5Dp58in3H/5Ty7D+xVgQvnlsHqgS359YRQFxIORGb0Jb4f
         qggA==
X-Forwarded-Encrypted: i=1; AL+hErE28yOoChe35xz5htmmKVIiyLuwozjfcoZsq2LNKCm/ove5eotjjTFWvAxF28RHXL03LxGqAA4v2eE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGolmHnLhH33oQe9HO3bvzwTxlSNTHUcsdgUJlH9XWg7OXbpq+O
	ykLgeq4ysN/V2D2JOCkgLfV4uX3mSjvhUbrr4Qpza/oLzqP/P3Gxd90H6A0GydciITsOa1oQObK
	BDkaa0KqLY2jbfA==
X-Received: from wrvi2.prod.google.com ([2002:a5d:5582:0:b0:4ec:ed4c:b619])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a5d:5f48:0:b0:4f1:6f40:9604 with SMTP id ffacd0b85a97d-4f16f4096edmr16722309f8f.8.1798720643244;
 Thu, 31 Dec 2026 04:37:23 -0800 (PST)
Date: Thu, 31 Dec 2026 12:37:11 +0000
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231123714.2399307-1-smostafa@google.com>
Subject: [PATCH v4 0/3] dmaengine: qcom: bam_dma: Fixes for unbind
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, tyler.baker@oss.qualcomm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

On Lenovo Mini-x Gen 10 (X1P42100 based) I am using VFIO-platform [1]
to assign the QCE/BAM to VMs.

During unbind:
echo 1dc4000.dma-controller > /sys/bus/platform/drivers/bam-dma-engine/unbind

I see a system reset quite often (SError), looking more into this,
that seems to be related to runtime PM, with those fixes I don't
see that anymore.

[1] https://lore.kernel.org/all/20261024161902.2093581-1-smostafa@google.com/

Changes in v4:
v3: https://lore.kernel.org/all/20261209125839.203681-1-smostafa@google.com/
- Handle error case of RPM reported by Sashiko on the last version in a
  new patch.
- Update the comment in patch 2 based on local Sashiko run.
- Collect Tyler Tb

Changes in v3:
v2: https://lore.kernel.org/all/20261023101536.3965344-1-smostafa@google.com/
- Rebase on 7.4-rc1
- Collect Bartosz Rb

Changes in v2:
v1: https://lore.kernel.org/all/20261020180804.140766-1-smostafa@google.com/
- Collect Frank Rb
- Drop call to pm_runtime_dont_use_autosuspend()

Mostafa Saleh (3):
  dmaengine: qcom: bam_dma: Take a PM ref at remove()
  dmaengine: qcom: bam_dma: Do not touch remote BAM in remove()
  dmaengine: qcom: bam_dma: Handle a failed resume in remove()

 drivers/dma/qcom/bam_dma.c | 37 +++++++++++++++++++++++++++----------
 1 file changed, 27 insertions(+), 10 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

