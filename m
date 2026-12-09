Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821159;
	b=fJg7PL37zk34ZDp2rU6TGY05nuxwRy8UCEAgQXczQxOgNBsp4FPapA8HqwvaMA5MSkak
	 uVO2ntK6e5q/S8OWZmM1rKoc6m4/mqxjmt7IVvC0NHz7jBupXnUM4YXIrKQFgXGlBI2OX
	 8Yk6rvd9TZ9qaNFk/MndLYTrjVuCjIB7Sb4Fno0LOrd6eQk+cd1gZ+qZb02+97IyO6I/A
	 iatHdGQF0Dy+ifR2JdlfmyAAa7TYGG2aVdN4CtrEhtMY2vznmVS+tR/Nb358ZDw6OxYVm
	 zOU3ij7olb5LTVLOgepH/mzI3nNKLNE/VyNqNKaqBfSDzcWvDO9Mb1918fpCkU7ck4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Hd4yRWgLRwEPrSoSeFWrDRRfyOGavUrSOy8Jt3jOkJQ=;
	b=C5PCd7ZYKE95n20sArMHnBGiuYVk3ZzTYjLZpE639LBF3P4McjBWfi2ECVox83AHcq1O
	 w3XRL2SgLNkvTfyYDXUxQXzepycCCPPOCZm+WScsaZSom1sqH+8lqnne8Y6ZKoXmtjIE1
	 XFzRfUvVd5Enm1sjYIerYMWGFWrehXw+k2r0MXbNMtW528xYM1A7DSqBHZag8ySefs/2W
	 2C2Fwuy731juSScNf6+sppYNcyesyeFgO6Yg3FC5cny/cVlx6MEbsmqIxHSEe3JDBl+XM
	 mNONasW4E02bUqnOEEsiTsfx5HFeEK+rDMidgu2fFLsJHq3mWBKcTOH7pZwGIfAj/Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pLwKNZGi;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C2A606A336
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 12:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C2A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pLwKNZGi
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc070a980bso4556085e9.1
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 04:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796821158; x=1797425958; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hd4yRWgLRwEPrSoSeFWrDRRfyOGavUrSOy8Jt3jOkJQ=;
        b=pLwKNZGiUS+vpjAnBJPtC1FuSr/sSuV7HIo83YOyhItW6HRzF8yY2G9+6aPZQ67ISQ
         DNie02UOk8ukp8WXdzqa0f0K9CYRhOtiQParwWFfR5g+t9tnzQNT6jziFBNJtMTzMx6l
         tqFR2e/z32T5l/VX+abcf7Yi2mzodQHHVZVchhjvvpnLVWILn3Fy7g+VSeoY9Av+Y20o
         ZHFrq7t6dcMfjLaqe+KGRVxJQaa7qe86uGlt48ESxFu4f9Q7Be/wI18CstXS1ZoiHVqn
         z75UkgthbXLw+UslC4CQaOjodxxDjhh54xMzD7aCEZ62yY9E7aErTs6z15nevh/WTEv8
         azvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821158; x=1797425958;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hd4yRWgLRwEPrSoSeFWrDRRfyOGavUrSOy8Jt3jOkJQ=;
        b=hYCa1sSB0cbug5TKFN1uic1Ce5T+pgJOkMnpPuyDKJAS1jkp5uW7sHw9OdXkRzqT+l
         winR+KxjFqjlLLEdjE/ezLw5hvUw3EXMIZCnr3lsqruWjFGNx+6LSwAkC6BfJHXPXuiv
         nHWTMqUBxfN6gb4V3ubAFZsEE/TzwwSWbolqXVXDe/Ddjj2IOC3s7r3LlLgM8qEu2TRc
         uS2u2Yjik5zKc6IXNcpk5QHVu5n64gLtFt5vxjT5sV/rzEU5/qGj3FDl9yjhVK14uWzK
         YyW3BvGtec7iPFFHNXQ1/dWzYdgEu6oLiEP+PbM972YcIW2t4lyFWJ6tYctHCLSLf7AP
         VRzw==
X-Forwarded-Encrypted: i=1; AL+hErEIzfpcBOe+oZ5DPkZE/F91vOZNEyTWcnTc5h1po9IXx1UxaYhZCJ1UbqxEdDBOAgk1MivYm0ZjqTk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8blupyxsmaocb9/L/59u7cqAgJyhffzYTYg/F2q23VyezerNhF
	6FrVp3WRtevJmMNhZ9jGpCZIJ9tmiafxwq8HutKJkfBUYuNmp7xmRmVjwOsZXL1pMZzqKNApoZ5
	kRQKxQKPTVutobQ==
X-Received: from wmql22.prod.google.com ([2002:a05:600c:4f16:b0:4b2:3c81:ca])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:871a:b0:4bb:6a5a:7824 with SMTP id 5b1f17b1804b1-4bc0ed5b4edmr45424105e9.30.1796821157491;
 Wed, 09 Dec 2026 04:59:17 -0800 (PST)
Date: Wed,  9 Dec 2026 12:58:37 +0000
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209125839.203681-1-smostafa@google.com>
Subject: [PATCH RESEND v3 0/2] dmaengine: qcom: bam_dma: Fixes for unbind
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

On Lenovo Mini-x Gen 10 (X1P42100 based) I am using VFIO-platform [1]
to assign the QCE/BAM to VMs.

During unbind:
echo 1dc4000.dma-controller > /sys/bus/platform/drivers/bam-dma-engine/unbind
echo 1dfa000.crypto > /sys/bus/platform/drivers/qcrypto/unbind

I see a system reset quite often, looking more into this,
that seems to be related to runtime PM, with those fixes I don't
see that anymore.

[1] https://lore.kernel.org/all/20261024161902.2093581-1-smostafa@google.com/

Changes in v3:
v2: https://lore.kernel.org/all/20261023101536.3965344-1-smostafa@google.com/
- Rebase on 7.4-rc1
- Collect Bartosz Rb

Changes in v2:
v1: https://lore.kernel.org/all/20261020180804.140766-1-smostafa@google.com/
- Collect Frank Rb
- Drop call to pm_runtime_dont_use_autosuspend()

Mostafa Saleh (2):
  dmaengine: qcom: bam_dma: Take a PM ref at remove()
  dmaengine: qcom: bam_dma: Do not touch remote BAM in remove()

 drivers/dma/qcom/bam_dma.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

