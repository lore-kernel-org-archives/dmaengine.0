Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380195;
	b=pnoPF6bDzCAasCZT05owrVLQ6ue7AzRcUP0DqlqMl3aKrSLUbC0KbMvzOBon+dMyhHlZ
	 WfT6T2l7B1MIrkHPr23XUMPihsHJC/ia86N0BBIykQZVqKo03VI22IbhA1nzPt/xSQs2H
	 0TXVg+sqrDXz7BxJzfqL/DrLyv48Nan81JyCaknQ1LF+B+GHFwgIL0qD58fHNmmsdAXRE
	 kj1dAu2BJbSBkq7FGSE2C/damodJpn9mt0CcHWuX/bqRTsJOH1v/JjZbUFUw/sA+H08PV
	 8NmhmdJm4O3MEIsqKLi9X4rBAeBP60ySW9ebpIysaueO8U6WgOs9YHjvPQZMqB+0F4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380195;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
	b=Sn1n6MUIAp26I+r5z1pxeUJl8Zy0YjN2w1XmkFiZeDOHUxzr5TYrDLxTr73DVPxEfM5p
	 nCY+Rgw5hoztRyXChzpv+aiPwccfz/ijh5OxYXPr6F9NRXG7brE0+M2f+UJVZyUYICfz8
	 NYxyu+Nd01kghb1kBfhEOcuH0LanhtGfVheoTwTpoYjsOzxoKrrtxdhKcLQiBvCB85lX4
	 71M72mBlqhD4xZq/vdaomY6YEG1Wq6Y+wl7/S7sfig/559+5gSvHZ9JXRbolS/v/gBcef
	 5PUQFGWmnJv+KnyiX03vkB0ZXau+gVpJGoXkcceXJedWX+iSPkeieNMQ5TXHdjAWxQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Nlct/AfJ";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Rmla99HC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CB5606A322
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53CB5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nlct/AfJ;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Rmla99HC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380194;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
	b=Nlct/AfJgWGQt/JlMwQr5KSUfhZMjba3uh58VTXeK0j+HcSCvrSqEt94uKySixrg/Q/duy
	wSwrDzXuFuyLiVa1/4upijjXtMCVOOVBSm+dypjhBLiAnQJkLEd2IjGX3OIXV/uhXz1zND
	qLkMbFT8e8LBsosWOQZvFZNxsNHYsy4=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-274-472rByrjMt2TEEC9toberg-1; Wed, 16 Dec 2026 00:16:32 +0000
X-MC-Unique: 472rByrjMt2TEEC9toberg-1
X-Mimecast-MFC-AGG-ID: 472rByrjMt2TEEC9toberg_1797380192
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so1403201eec.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797380191; x=1797984991; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
        b=Rmla99HCwiuNmN+Lj1+/2j815JXS3dnEDbgIQNiIre9VgzHXk86UcC8CKvRJ8o4SOC
         INKELzMy1XjT/GVJUJYcPTZz3aMCO8aut4bJ/icuZBRQ5UUWzJXJJf79N3E0jXNng7b5
         W2KcXzFkndhTPzaUKR/Zqn9H3bU7155wnPmnVsezhza7pi4SC1++9ZRiXZP/03Td1Hko
         mTMTSlR04ra0gQiGKoEtGjGCt1caPUhrobrsBM98V69yV0/+Ss+LSXtd23ofxG7Ly3e+
         KkPPEmT6M5tOfgGfNp8AJgynHQsg1BzY6TjRg+cQ2idzLTetXFcuBLn22VVt0LikUYwt
         0CsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380191; x=1797984991;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
        b=pIAekB1WZadvJFzMT9sI6RHU6tTevq5mdGvd1o/bm0Hio9yOX6zjORF5S7WHbHRf6M
         My5/axU8JOoLckwTj1MOcy314uykubMlSbc++wt2uOn0Ga7hTJjJPvMMKY8+i8VtIasw
         GVrYLOyMzdvqOYy37eAuQ2FBT9jmjg9K0Pq1073CE9UVrvURDijgrO3Lg/XkQFXskcez
         TWrvqV63JMWnp4eLKfCureQIYo0XQk+d/CeXu44OfmKjyBlGSCykbRk1NqyC1g5lYQj4
         uuKf8JjwM4l1A4RfI+0AsrB7oONjZ88sHVIJWtpi03ugKjXFXGl3NwOTNYZU8OwM/VQW
         Em0w==
X-Forwarded-Encrypted: i=1; AL+hErFebNIpbtr+VLosDgIdQZ3Y0w3iBiXotc1dbM1sBj4VcqBcyd7YkHNGgM6TUr07I8Oam/HfXkkiDyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgle0PXlcEJGbeBGHo/FTlA9a1exb/WT+gkxEPcoeK1/S4Xwgh
	oHQz8ww0OkL3vP5a/jqBrZEoVxAub/qit+Pqsn2r2GAb6yEmprze2Mwog3yx+kbHC40f/9ueAS9
	OM0G2FjMBZnUxkAfglYAuMQVPVC+q39cTTKgEdQxbcyOjN89oe4wvLh6TGQrkCg==
X-Gm-Gg: AZFdTZf827ZXTWKO+uPnOc9YQVdHm0fZUsNmrHxU4E0BtBgxwHw1VFJ64tEhpVTg48L
	nLHaQg4BD8NrsiJnFIhuLGg/Zn4JDHJYfwZmSDasavmRXbt4c+VFn65VqEDUbOLkDaOsg+jypQ8
	8oVGYgtF4+8dUoMcM7NLPiZOYJW8XneER18vLRl/uvSjSUjsYvh8lkg3zJPmJFtV26ig0tOl5h+
	pyY6m4aq7oB9QYC3U4HjQ0lPMsxnIw1suRJy52mcF6v5q33/6YdST7hXsAqVvHAchqAI0+ibumz
	3gKMkv7bhrE8NEyAOpCAQFsrUNDFqjcuOnUa4cXzO9hA0fEG+LWzMGZo3y4VPNPNk7lIXD5Sn4U
	lJ7thegQfHq8tWy9LM7SlVtyL9d0hjsMAHYrc9XEmu0lmLtcjazYfsrcIIh42kNepDQYXtvC+3s
	3XNd9l2HWPng5QNokAejxLyrkyl0s=
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr323436eec.10.1797380191438;
        Tue, 15 Dec 2026 16:16:31 -0800 (PST)
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr323387eec.10.1797380190879;
        Tue, 15 Dec 2026 16:16:30 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:30 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Subject: [PATCH v2 0/3] dmaengine: convert to subsys_platform_driver() and
 subsys_platform_driver_probe()
Date: Tue, 15 Dec 2026 19:15:56 -0500
Message-Id: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQ6CMBBFr0JmbU2nKBhX3sOwgHYKY0IxHSQSw
 t0tGFcuX/L++wsIRSaBa7ZApImFh5DAHDKwXR1aUuwSg9GmQNRn5fqaQsuBlLwamUWhsyUWmGu
 PJ0izZyTP7z15r76czAfZcetsRscyDnHePyfcvF+++M9PqLQqL5rIucbn5G+RXFePRzv0UK3r+
 gHYOZrRwwAAAA==
X-Change-ID: 20261105-dmaengine-subsys-1dc716130f14
To: Ludovic Desroches <ludovic.desroches@microchip.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Paul Cercueil <paul@crapouillou.net>, Viresh Kumar <vireshk@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Zhang Wei <zw@zh-kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 imx@lists.linux.dev, linux-actions@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
 Brian Masney <bmasney@redhat.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1581; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=vWC1hF9/D8PQuS0lvw4agVr53R92crZh0ACLAT7qYsI=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVb/iG/sudOjV51aGcPSVrPdc53O2MkjKX+b5irev1p
 J3cEg/6O0pZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZiI8h9GhhOavSzh3xTbFz6w
 rvXfEuImyhRbs/CEhFnvnvWNbtO8exj+1+r+n5flZDt3Ssx+m8bFvSb3HrctPvS/lashXWDGFaO
 FfAA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Reduce boilerplate code in these drivers and convert them over to use
the macros subsys_platform_driver() and subsys_platform_driver_probe().

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
Changes in v2:
- Rebased onto next-20261215
- Link to v1: https://patch.msgid.link/20261106-dmaengine-subsys-v1-0-780eeddbf3ef@redhat.com

---
Brian Masney (3):
      dmaengine: convert to subsys_platform_driver()
      dmaengine: convert to subsys_platform_driver_probe()
      dmaengine: fsldma: convert to subsys_platform_driver()

 drivers/dma/at_xdmac.c          | 12 +-----------
 drivers/dma/bestcomm/bestcomm.c | 18 +-----------------
 drivers/dma/dma-jz4780.c        | 12 +-----------
 drivers/dma/dw/platform.c       | 12 +-----------
 drivers/dma/fsl-edma-main.c     | 12 +-----------
 drivers/dma/fsldma.c            | 14 +-------------
 drivers/dma/imx-dma.c           |  6 +-----
 drivers/dma/mcf-edma-main.c     | 12 +-----------
 drivers/dma/moxart-dma.c        | 12 +-----------
 drivers/dma/owl-dma.c           | 12 +-----------
 drivers/dma/sa11x0-dma.c        | 12 +-----------
 drivers/dma/sf-pdma/sf-pdma.c   | 14 +-------------
 drivers/dma/ste_dma40.c         |  6 +-----
 drivers/dma/ti/omap-dma.c       | 12 +-----------
 14 files changed, 14 insertions(+), 152 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261105-dmaengine-subsys-1dc716130f14

Best regards,
--  
Brian Masney <bmasney@redhat.com>

