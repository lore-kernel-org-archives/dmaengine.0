Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633962;
	b=K2Ay0RKrdNTV+gYxl34LSO5XBNJQhlq+fWlVXZEKLipH2X2cxItgj7wFeqHyL5b/d4Ny
	 x/VTRMnhPkJPckpbzvTeviKbcXt8S1eXBsq5pOdUbDRTF75g0NN4HO1t1o9Oy4jzggrGv
	 vdU26iwN7j62eWoQZEhpNwpO/JgmNYwJrdiHNOH4wEm/37E1kZAxKkC4O4UPUkRtPwFCc
	 RB1M2LIcIdekekK47xviAiAJXN/puURsRKIMJLZ3VwFVnEp4ORT5mtYqd+Fv6eslTVRKG
	 +XMevhstHNgcJpHw7dcc4dqGZNtH0/1tSWLXjkN5hsfGJeZlcmFfyrXZT/ycYW5rrVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cc7TVKlKgI0Pz2Qq9Qb4PgpCjfPmiDHScemiABMHr8Y=;
	b=xQ89TdiFKFENAZ3ED+uWlpQdRsVicHmNjxla5u+yq9jrjTCsaBfe3+pTlW/lWYBjY+m1
	 p+IjQ3s+YKFg+tQjZ83VHxD+c51Ma3l20qY9Yti41f+EVNbcFIjoKcLQJAoPPqCE1UTe3
	 uE1xHBPpg5mjO+m/ZvljeGjJQAK/v1oYaovKSH7PJ9XJrWS0MivdVjs2TTu6RiI783Lrk
	 x7VXZcum3fMdUp06o5hbKEDakq5b0AIaPIv1556UxWeOhvJfHMYSzWOeLf1OX/4non8Aa
	 DglgtPkfnGDXNLoPJMSlawvahEv5RWrrcRvpCxghpGn2J2eYcziHWxLZR14DD9sg7jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIFe9S4X;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECB6606A324
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 08:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ECB6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIFe9S4X
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso2050083b3a.1
        for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 00:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633962; x=1797238762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cc7TVKlKgI0Pz2Qq9Qb4PgpCjfPmiDHScemiABMHr8Y=;
        b=jIFe9S4XxwtHT/5egkUoMxFBfVhm9nQOtoKNTwAj3h1HjN+Rt0AogGai+si+HmowVN
         vuxq+SqhXpb8EW+8ljFZnzgbJbxxryS/afoKygugQcslxlecXQRRAL4AsW3VQ1noPGJr
         IIKyEiQhFnf8/cqHoZOVdxi5mfTwZrf39ITuRKzV0d6Z+EYwG/qbCit2ymItubfS0LlM
         FQEeQ6DCEiV65dU6JIzNsAlaTvk4L8y8SBYzMazbAgzQRrI9HKilwzwSX1mylOP0rR3d
         rieGPv3tU3EREp3w5iwHi0ZKWzzMdH7JulOy+GAlKSGhNpFsPjDDdZFfTKN8fBh2xSs9
         /snA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633962; x=1797238762;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cc7TVKlKgI0Pz2Qq9Qb4PgpCjfPmiDHScemiABMHr8Y=;
        b=ApUPCIHcGonbjLKcKEmcYB+qB3IkBtX4gUmsVTMbjsqvfkcL7IepLyZQTfxNQDq3P3
         czbaZvxiaAR9i8zofRefVrBe57MLf01M2OIjqGG+jtpm3ZGOoFX7dO/x8a7ZvXlbUlT0
         gwPJWToCLEEHvzctHQVJon0LsP3tFkKuv1kim5BIWzvu9ZQPTh2aUopMpnDtD2j1UUQS
         8FOh1ht34aGLUnZAK1lBbk7noT+9in5NTmBegIdorek+8KNbj5RwVHrD/99kaANGJpKq
         X5eY75dgaDSGHboXZFLv6d36D7Rtgj4UjKJjA9f/Ycwa180yf4wQymS5QX+D23qWCEuA
         kxxg==
X-Forwarded-Encrypted: i=1; AL+hErGhwBdF1MEz6cr3YOHM86wahNoi8gW35uSNJimYoCwi9johrXemwJm46VU14B2GMXE5qW/BfMpt8hs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEiGg/DQE1eEYh2f2AnB9+yHWfBzZS9F5yoBSrNNktwGnPn1KB
	ysv9xrubLj5/5gBn14Fwuv9BEGwP5pEeoyl2pPUmlxVGhGrzBfnmQtQB
X-Gm-Gg: AZFdTZf6zKMdC5OMsrZJXpNgJfPjh51uaQIe990d3HZf+ziqn1ROHD3zQi9skQjo9Tb
	jmQNS1350lqP5y4BsKex0sWJP0T00E4nsidxBcYMtrHhneGZY1UEUrZAM6SWrh1Mw3ZoTkPAVsQ
	bNaopPO5ePaamTuhlaxl5YxpTeLtLzpy9r7pI0f7VnvkGxDI8hNiXd7KOgXjG5gJcN7g4ckZp3w
	6uw/Y66k1ES5muvyz3N7XaqZGjalbp5oNGBDhD8+P8FQVTCbPwTPhHO4MnfURGgDagBBQMsyxwT
	QvkP/+Yyabk2XPdg0TdsUXPb7lWUVfSBZ4UzAZLPZnmJ4GbNUBdE9FYKyG4ztJWc0w62NJLo8ht
	xaY73cvZ+jgF1KPI58Wl2KklkCUASgDHG1a4SknRRPzt/xV9MN1EvdZjoEDGk3WIqpUaeu7ydfz
	9kk+otcM13o9c6isfvJG03D90k/pHj3+ajRb2tmsjuzMnz66Z1KQX0Wk4f4ye/V5JZr4b3vopO2
	lxzSj7nqBm2OPKalaqkUyuD0afv9QbWMddMCHcgCJovfBl39iD1YY42rYVScUVUH8f9MMmVPds9
	NnSpWN1+Xr7uFpbO6RZ/14D5gNcpclYWUnQ3Sc3sP03GNjm58O4=
X-Received: by 2002:a17:90b:4b0d:b0:3b5:7d57:11ca with SMTP id 98e67ed59e1d1-3b5cbcbe490mr9526442a91.37.1796633961694;
        Mon, 07 Dec 2026 00:59:21 -0800 (PST)
Received: from loongson_v3_cover_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e2802c7af8sm758407b3a.16.2026.12.07.00.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:21 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Keguang Zhang <keguang.zhang@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] dmaengine: loongson1: fix empty lli_list handling
Date: Mon, 07 Dec 2026 16:59:12 +0800
Message-ID: <179663395238.19732.4617208337571372786@gmail.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

ls1x_dma_prep_slave_sg() builds a descriptor with an empty lli_list for a
zero-length request, and ls1x_dma_issue_pending() then dereferences the
first entry of that empty list with list_first_entry(). The first patch
rejects the zero-length request and the second makes issue_pending()
tolerate an empty list.

v1: https://lore.kernel.org/r/20261026115113.3359939-1-lixicaicai@gmail.com

Changes in v2:
- Split the two independent fixes into separate patches, as Frank Li
  requested. No code change.

Changes in v3:
- Simplify the commit message.

Wang Haoran (2):
  dmaengine: loongson1: reject zero-length transfer in prep_slave_sg
  dmaengine: loongson1: guard issue_pending against empty lli_list

 drivers/dma/loongson/loongson1-apb-dma.c | 8 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)
