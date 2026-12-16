Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388116;
	b=fCvwfzZ0wJKeFEnPfm9uB98YxdXq3pGctV2ypWZ6+AKoCqe+PsPOYdRsaRM+vHOQUE1z
	 OS8ksxZhmX0DwjJizx1TUGPtzOCCsFn7iaRXZPPnxMb2Sp0vxrRVp3/ZzEjwqtM/3aSVl
	 VM1KFI45k6zYAQ2uDPrdrmqpS7CQul/Lcu7w6SCmokGmO5DL7/QLm7Gfvqk7WBgocX7m/
	 oWXK8pqGi4327kz9HgxqPavUrzmuh2WLuSevtUJhaiirSpd49i78WC6mRjdWwrs1YzlQl
	 dz32r1BtMeBdHZqzI9CwCzd1wxCncX3i5zTfkVsLh7BcqY9/Kj2jViCdCscyZdBS2jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cdokg1d4EOsU9/bFFxMNOj3TjL6WC+eMVW/npVMstLA=;
	b=ZNnEwefLsxNzyRVlvhErUz+sGuAziDPkzPDD0mgcLUGbuzWKkDyQzWpWrh9Xh05A4z+n
	 PW2UaCMCQuaUJ8cUebymlg429avdO+TUwCbSPySbV3tddPAwCFs6YGpqLGG7/tTW2I1J0
	 6z24fbhV/OL12B3SV8Rch6akGPqk0lmGW2sc8QVIL3VbhIbYX40ihLqqlfXEUwdcPMo70
	 hM2zI0DmPPRSxAe0JlC+Dm9SFfLQb/iAkfritDHB1Y0lP4cxo7+70UI2Uqzk20B49Wlu9
	 d2wAVUiGE9IVAjvCdUcm55EdloPpXn3mbDqk4DUPe3ZIFENQMQGiL3ZOhEvqFkftrDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lojad0eD;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B3B606A31F
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 02:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2B3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lojad0eD
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b0dba37a7fso15500057b3.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 18:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388115; x=1797992915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cdokg1d4EOsU9/bFFxMNOj3TjL6WC+eMVW/npVMstLA=;
        b=Lojad0eDuvqq5J++91Mu7FY3WlLffBbtOm+P7wS0aW9Iw9A+7xRmfVEtNdGkGMBPTT
         E7esJTcNlzKlUp78lWy33Va1Nz7mmDeqrJqAqzfPeiCvnhQ/1QwHS1uBnDtMj6Xp3P8d
         eu1gj1CltOPRsf6Vc6WarUw/QJdDSyc2yDC3f6C0DMfea2+78xUvz+ddNIWIXzexxCbi
         UX1JLl1AuPSt6PDPJYAitvZyAtnnPZ2UOE/PJ1PnTOwR5wb/ICNX4+iZXHdtmsKZzmRk
         Mcj5MebwHef71zXeZYmMmRTiYhxO9Jgl2GvTXJmmP/pJ+bMxTScl7wZU48OZRuWbPyyH
         sGtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388115; x=1797992915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cdokg1d4EOsU9/bFFxMNOj3TjL6WC+eMVW/npVMstLA=;
        b=mvus4h7dm+1z9VZoST7DHGZJJ/5pebwkloa9//ImOapcmyVU45CFYl586L3Xr25bFZ
         B3YE1czz0rHlnEu5MQWRlftakkKmU9Bjg3+9yyOoaa70HWm1x0ba2a/n1Ab0Ps4Z+OML
         BVtzVTOL3jbTVBAdzb4oZs+QFLsLlxPAFq/z+uJg83e1Aa6e9Du/AAukKgxuHwBijH0d
         pO4yzA25n9XYPraLr9JENxtqC1KRuskOVkguD7VT9VO4wVz5+N6bxDe5QpGRcKtrGqjT
         qD+0X8KFYtp89+AFWzuX/Uz1xu41wuRfXT4kRZzjPqOf8G2FaChHAHbfBBxY/01bD2j3
         C1hg==
X-Forwarded-Encrypted: i=1; AL+hErHms21B/715Gmy12GDHjYElN8ZJF9y+m+XaZs/94i4wfBMeyRM9z4gmc4wNvWyDwyA8lmrwIrZ8RQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu7zlIAynMEeFYOqr0B5OYRD8vjmapDnEhqZz8KVFhSxK/pdLt
	szWxyGBPCc4mWyDfjil3KaaS7n7kzrdt6tgP4mrYtXD0lj6lEAaaNUHd
X-Gm-Gg: AZFdTZfuUQ1yU376X0H+o1y2P+IufyF6bh/+ekp7Blg1TYQ7IBowYXe49pLcnV0vpyD
	6OzR5tIPgmFWAc1kdF8F/5Klqh5Et7ENHkO1qhjdO4Tahxpu+rEjP+zuBiVUAeMXR+XOeGZMvB/
	8V0gO8y3blfs41WJa9VHc0k0IplK69GZk4KzF79RmLchzrAxFlkLc0gI0/X3hfj93ARueF9OCDV
	qjUoS0FPN66qINOqotbjxgKbM1GIr4n6WusQ1pEngx8K63nw+i3szLJwhK8HV+MU2HR+mLVUD9o
	BgIQQJC6/G6j0dirEF2PRNrxuEil7+zLil3vly9Xt2vEDmAUsp5d161HM2tSLjMPdo1M8pDH3ek
	1OGPgko2H5Hb8XCIKIPDQGtQrm/Wr4mkYyoBN/GqnSYrwIceO5RjrgJjnsrp5MIbw04BB942ZYy
	rG/SbhZSx38wtobows3SoEerqiG04Fu0YBkg/JthjHw09VMQDTrPEu9HQTIZCKu3xno8hE9hx2l
	SFzlr32aptHdoEiKGWfpBb2ewDJTtENLdrEahhgpJRvtmt/st15jc/MC3CB9ZqBJgfFZmwdOk4L
	xCg6sohF1bx3BaE3UbpjbjakF5kyMOw7WkQnAZwUUVg5mfc5z4ZUVuwT1zuPPyIHU77BdaOaYNg
	FohIFD1Pgmp6Dd6WG8iHjE1MNNbr8nt5f3wZ15rpPXjfRuJO1vpptcgbeDx+e2iitU12huSVJH5
	0FaNAYfaiIdGWDup51M1qjqJbjzfH2lfmxxTHpPObxzzG2cuZAXsoUHeznD4aLhn9VmTPwvvE3V
	bDHcz3gAqF6SFgikxI=
X-Received: by 2002:a05:690e:4848:b0:675:690e:e6a1 with SMTP id 956f58d0204a3-680a44dc266mr217759d50.120.1797388114545;
        Tue, 15 Dec 2026 18:28:34 -0800 (PST)
Received: from localhost.localdomain (104-12-105-135.lightspeed.miamfl.sbcglobal.net. [104.12.105.135])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433958sm17947777b3.11.2026.12.15.18.28.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 18:28:34 -0800 (PST)
From: Jason Perlow <jperlow@gmail.com>
To: Jelly Jia <jelly.jia@cixtech.com>
Cc: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robin.murphy@arm.com,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 00/15] dmaengine: arm-dma350: Add slave support and Sky1 integration
Date: Tue, 15 Dec 2026 21:28:33 -0500
Message-ID: <20261216022833.40099-1-jperlow@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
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

I applied v8 on top of v7.4-rc7 (needed -C1 for the context in patch 3) and
built it for an Orion O6, which boots with ACPI. The module loads, but it
binds to nothing: the driver has no ACPI ID table, only of_match, and the
CIXH1006/CIXHA014 devices come from ACPI.

Is the series intended to be DT-only for now, or is an ACPI binding planned?
If it is planned, the controller on this board also reaches RAM and the
peripheral FIFOs through address windows that differ from the CPU view, so
the command links and FIFO addresses would need the platform to make them
device-visible (dma-ranges or IORT/_DMA).

I did not get as far as testing transfers.

Thanks,
Jason Perlow
