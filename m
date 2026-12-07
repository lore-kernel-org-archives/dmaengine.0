Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603659;
	b=CNXpr5kYZlN902Iza6gb9i4eq8WWeJmq5OEPqlWqVE7maCQBW+YrLygX0SZ0TNWleAse
	 m13TIfrsTReBVNCEnBR1s3e2dD51zHYjj+kyuhZNUQgUqJKV9eyNFP3D58URaZAtmKefV
	 ZW1e1SrUFSSRrP5zdxOBk4cRztFRr2ouDtCeokngMxt0pWrGHHneaGRUD0QCK0OHtMmk7
	 oeAsXbRxjQ4VnqQrM/Z0QLRwXDIgpGQ2ryt0CLLX4f290cd6j1pEH65J9A+gviBBRfXC6
	 MF2BoBiC7Iv2XIFJWhft21Kftx1926ig4KrcQVZ2c+0sFmf0+ivRlfNd65Gn8FmeSbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=c51YeYCWe6y/qHgArU81drcCLkYpuF2PFICE+HPCXDY=;
	b=qG113ebVyjValZrGSne7tcOnOm2gLdB1J3g0H79JhVy97IDc+4evjqJccyt3TQ8Ri1rC
	 YzaD63sQV2iubWCARSHlOxs9qcAuhMPm2BKhg+bRV/wPzNhYc+2/ajSfVHuukFBMMYV5N
	 oPrslFjCVQaLkk7MtzjgGAALO+sjs4TJrO1d1mIXBx0muGkMCB+e7/2/6P8ErylVOxp3Y
	 I8uYSYdTTbYQbkundIa/xiqKu3Wr5cg4YED1ny4BlLInVmqEr45ChXdjPAckttY9qBXAc
	 s4AVVL1npu/6cottvTBSJOGyeZgxivaKaHu2+hR52C3BTjsl1MJze+VcrJu+wmKnv+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jX7Sw1ee;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3711606A321
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 00:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3711606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jX7Sw1ee
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3620031eec.0
        for <dmaengine@vger.kernel.org>; Sun, 06 Dec 2026 16:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796603658; x=1797208458; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c51YeYCWe6y/qHgArU81drcCLkYpuF2PFICE+HPCXDY=;
        b=jX7Sw1eeu4JSJSI1pjpnAN3cxwd4RLltcWSNVzjnI3BHX0O3YGDfJOCBNKkDm9Bj0N
         anyo1Rohg7lMcxqBsnjU5zzxqSyQoH7OQ6vpjdBmdRGtBCdQDKVTjCZRq3Wq6qtmVBJ2
         p9zyTBjkgMk5t5LPgID/qG3CbFOof4x6zjp514IwnOB/0RPXKAmuqXDUug915RAGxuJ5
         srijKmzPQH4U8sjOdGgV0w/y7sSxu41B+vMO9brDmgkTSWczgSUOI5XZz8CuzoBMMQaO
         kqA5kPHhsouLlUeqLWkHVewQO7AKM1q8eJAve9Ljnx8VltmTzkBw3O4pVMrpg1l7HBgO
         8FMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603658; x=1797208458;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c51YeYCWe6y/qHgArU81drcCLkYpuF2PFICE+HPCXDY=;
        b=XcpKrIInTlqIqTQ8Jk5fewy4KjNcIz1y6pf544kvIqoU96bs6N42VCcwwV4tstqrUm
         6w+AXbYlZCc0/phMlhSuAqrF2RsMREgkHQwRCt4urJDjRmutSoh/yAyxLF50ZMJWVaIW
         kV6eMiimyBAntzeU9NzC8Ozfh/ewpsjx48T4UbrOHDbSRmeM4RJcOVNxvhlo/bZvH0UN
         YWjgviHJH9KzX9amDYQQ6tf0+5hq/tQwluGUQZe2E09LXUSzY5UEhEW0j41A88DH3tkM
         PZ5UofieKq6JdYLB0WBub8terp+jKfPym8sXvYy/rEtjzSjcEcJyyek+/dFqsaP1UvEX
         wZRw==
X-Forwarded-Encrypted: i=1; AL+hErEe9NW6kY2YPWQDiO8bW8dEcfnJL9VM1U5m0FZDVbZKVNDcZBJcI9Cdx91flyQMMwCT2kalPWbtRo8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmW31Ph4YM5xTwi7ySskJaEKIAkvp7nLsv5ZMqpMckCBHzWivi
	0hM1wJko/ugfz3QOdeDKmdON5+R9MFeWFDrgI60hn1jg7UabPC/YaiN38u6lrF81T9yQGy4gk9Y
	H6HmEnFYEGw==
X-Received: from dycph6.prod.google.com ([2002:a05:7300:dd46:b0:384:71f1:1227])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:808c:b0:37e:9a3b:76a3
 with SMTP id 5a478bee46e88-3875215e106mr8791172eec.11.1796603657550; Sun, 06
 Dec 2026 16:34:17 -0800 (PST)
Date: Sun,  6 Dec 2026 16:34:16 -0800
In-Reply-To: <2026120729-grooving-gesture-e2b1@gregkh>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172157.3910122-1-irogers@google.com> <2026120729-grooving-gesture-e2b1@gregkh>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207003416.550115-1-irogers@google.com>
Subject: Re: [PATCH] dmaengine: ioatdma: Wait for kobject release in ioat_ktype
From: Ian Rogers <irogers@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Vinod Koul <vkoul@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

Fair point -- I should not have sent untested completion-based kobject
teardown patches, and you're right about the module-unload race after
complete() as well as the overly wordy changelogs.

I'm withdrawing this and the other completion-based kobj_type::release
patches and will leave the FIXME comments in place until they can be
properly reworked without completions and tested after v7.5-rc1.

Thanks,
Ian
