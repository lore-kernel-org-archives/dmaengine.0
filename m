Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064415;
	b=PxJFp7D/pwqW6Td8yRfDQYeQzF3gynYzBCE9MuJTz40OZ+8wFKFCKCKw5K85XPnlivB5
	 eJ46Uwy4n4DED3LrQTLGbvgCnYvfqaiswYXHYVDPPkv37o2oxi1CBmtd1GlCRq7EP+1L6
	 c24l8aCxkdOME595MdGGTM5uq9LwYnTghyh9cNccFFe2jxF7DvYf4WClRWm4bcFizSZcX
	 J/JeU1e8E5Q+PBoNG+mKFs0RwPZWcCITC5M0PUM8bCGeJ2SEN/Ah/WL8EzWPTHSHdZogu
	 PI7ignazkjeBbXKc8oPkekG0SzZawFjqXOt7+fEIOImzAIjuyHSF770onuDIPPj4mFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GAV0QPqZNO7B7T8xJAE2bYUlh8vl25bcN6jLifU/u1o=;
	b=ZawKx7e892Yx2I4/r9qDHuuPq+vLcUhrLtwLfEesvkF3ktrQtkOqKuv+jSrvKvUJuVmU
	 SIbxDUJjyuegBoc/r1NO1fuV5/AtDvNk83cqLgKRiF9kjeo6wfjXt8HKSza1+OtgVjYpc
	 SHYLv9OAHLO4qqBjk4IDyfvsNqiFm9R9zGm9kIBmlyI3WMo8cpH1+BrA32zcYjHUNhCP4
	 D2lwocYZYcrlkO4lksBVitrPQm0H/3X7f4lmg2HCtpgnW7RyRcjSBiteHDCnqnrUJ2Fct
	 mEoDNAiPkgBb9T9JjnF+z6uwhV2TW2EtRT3vudmZVFdSW0QzMfOvWpy60HuN1JKrNjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPt3nu8m;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A74606A31C
	for <dmaengine@vger.kernel.org>; Mon, 30 Nov 2026 18:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A74606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPt3nu8m
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8a72cead747so21947737b3.0
        for <dmaengine@vger.kernel.org>; Mon, 30 Nov 2026 10:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796064414; x=1796669214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GAV0QPqZNO7B7T8xJAE2bYUlh8vl25bcN6jLifU/u1o=;
        b=VPt3nu8mqi4/7XTCa5SEWeDyWQXFq8Js9fADN2sRtBYpMXncy7yKhSM5r0eTdsHZCY
         Hs0bVAu69vg6jX3R/tGo2b6aNR59nPav2zTjMwjXKjjQZV628QmpsqkYvtzG7dAtlqIm
         3dTZ4QAHt+K/78KhGnk5Yq3II4WbouSQ99xlv94uR07pL1NPhNIJmysoaCZf2Tt68MMo
         +7v4H+Bkzx0CTlgCoqMQnyhnK4by/Nzjz0IlH+aDEuiMHlprY3+Ol3Z6zhE+f5Ehm/Wi
         OLQt9PAlESlSkkOf8/8I+8u9TQ4QLBS9zx7JVq1cBHbPonYLX8f2bmaWW+WaKW2yUt8Y
         nBRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064414; x=1796669214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GAV0QPqZNO7B7T8xJAE2bYUlh8vl25bcN6jLifU/u1o=;
        b=iX8ZsIre0Xbz4gGdAbw+iLLiMk83ySfdrVp/MpYT11m0AU81pe/AUet8ORkqAo1IMH
         mR1wWQnNMRjfcO23Nrn8acMoKN7bklXIiTlQS5SVxEAPaRqBomf5D0kexzYEWT7eB06D
         A0s/2nQrtJSguJEC9iURnQxPqJMEcsPYECpEnoX7FXeitmij9xdtOOs5yHkkjmXPernx
         6wrl3pgEpgHgsYqjwO4UNZ2gSrkp7+8HYHa7QLn49QCsNFEWZtGTgX2ZOz4jFh9kyfDF
         p8WKzLIVhDJtPTABNNx69yj5f5D7L6CyMBpEkv3oSmzf+uGir6opz/yCsqeGGtclZNP5
         2VGw==
X-Forwarded-Encrypted: i=1; AL+hErGCcngV97C0Dq27ifCjtCmU6GTd5j0DUt3sBNWEXZO2vRSIw3F6+rNk3I/rMnK8jAQKGrfdwDx3d4g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZF2xGAFlksNinNvswsyYvMVIGNyXm9yhMYKs7/jQxplNYpeDe
	wmVmjFbNxWKshMaCaApkWd6zd53r6NaXxTxQ+u5DzoJ5G8BJ5LdbKfw=
X-Gm-Gg: AZFdTZfNv+0VyCgsxuEiS78CSlub/d9fjwqGEPT4zto16toAP1wZwOJfRVsJaiXcSaF
	FuYQXzhodQu3GNIpMFodbzgBiXphx90/WCWo6XLs1iq4TDRyu4u/5Gt5oRZ6j5s1gknyooPTXAg
	yNfwd7i5mJ6v32ySnM/Ef/TPquY8nY/ZikTEv8d+Jubm7fKLscWv7we8r/Z2Soe1meuAKgb50Pu
	Gnul3QMf9IVglhC2iuOk4/4n6k3snU8SmKeY2MHOpnn28Ex9X2npNXksbHmbk5u3cb/LFxkEC/g
	LBAFBH3S0yNLaXEqtv7x8LD91uWnWaEHWY85ZVnj8odKPrTwqTjW+LN9jtWcrp+q9gOvEw3Ak/H
	5iGmo3UdFr7MRuizqaycCU69ln4iRDQIndRfqdCN2niX1k6tTfHJatYeHYPfPuLS9A95Af4AYnm
	+3iOp9WZ25ycqJ/Z2RRndTUjskqycvawOUmKRKg9Lttf4JCx2qD2CDwuIKkziA5qtDv1Vnnds9a
	pOPNaSF+Xv3adSyd2dPWzdRmrWb5ssB822IqXChRyzZwe4dNWd9ZJlXmOYZEjftEbHldQAVnxce
	1FLyTMiW4RotJfUDuFOIDn1unkG7MDWsGjWyaUwUvAHmJYtLqIQvboZ5mNQL9ft/pt0irMk=
X-Received: by 2002:a05:690c:442:b0:8b5:9429:f0cb with SMTP id 00721157ae682-8b59429f35cmr48839587b3.11.1796064414099;
        Mon, 30 Nov 2026 10:46:54 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:df8:9709:d11b:8e64])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202c089dsm131627437b3.22.2026.11.30.10.46.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 10:46:53 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: Nathan Lynch <nathan.lynch@amd.com>
Cc: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	David Rientjes <rientjes@google.com>,
	John.Kariuki@amd.com,
	Jonathan Cameron <jic23@kernel.org>,
	Kinsey Ho <kinseyho@google.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	PradeepVineshReddy.Kodamati@amd.com,
	Shivank Garg <shivankg@amd.com>,
	Stephen Bates <Stephen.Bates@amd.com>,
	Tycho Andersen <tycho@kernel.org>,
	Wei Huang <wei.huang2@amd.com>,
	Wei Xu <weixugc@google.com>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org
Subject: Re: [PATCH v4 25/25] dmaengine: sdxi: Add DMA engine provider
Date: Mon, 30 Nov 2026 10:46:51 -0800
Message-ID: <20261130184651.82196-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261103-sdxi-base-v4-25-3668ccc7aab8@amd.com>
References: <20261103-sdxi-base-v4-0-3668ccc7aab8@amd.com> <20261103-sdxi-base-v4-25-3668ccc7aab8@amd.com>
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

On Tue, 03 Nov 2026 20:50:06 -0600, Nathan Lynch wrote:
> [...] The wait is uninterruptible and bounded
> to ten seconds. On timeout, suppress remaining callbacks [...]

Hi Nathan,

Following my Tested-by on the cover [1], this is what a faulting copy
does to the provider on the same system. In short, one bad descriptor
costs more than the one copy:
1. The faulting channel stays dead, and releasing it takes 10 s.
2. Under load, a fault can stop the whole function, and every channel
   then waits 10 s before it fails.
In both cases the error log sees the fault at once, but the dmaengine
channels do not act on it.

1. A faulting copy on one channel
---------------------------------
What I saw, with a 2 MiB copy to (or from) an unmapped IOVA:
- tx_status reports DMA_ERROR within 0.2 ms, but the callback never
  runs.
- The channel stays dead: a valid copy issued after
  dmaengine_terminate_sync() has still not completed 5 s later.
- Releasing the channel takes 10 s ("timed out waiting for DMA
  channel 0 to drain"). A new channel works at once.
- With a half-mapped destination, nearly all of the mapped half is
  written; with a bad source, nothing is.

Where it comes from:
- The context stops at the faulting descriptor, so the fenced
  interrupt descriptor that ends the batch never runs, and nothing
  completes the transactions behind the fault.
- Synchronize then polls for an idle channel until its ten seconds
  are up. sashiko predicted this from the code on this patch
  ("context stop-on-error prevents IRQ reaping and stalls sync").
- The error log does see the fault. Wei's series [3] adds userspace
  control on top of v4, and with its first 13 patches applied (09/44
  handles the hardware error log), each fault logs a descriptor
  buffer error about 0.1 ms after it. The channel still behaves as
  above, since 13/44 kills only user contexts on fatal errors.

Question: could the provider complete the pending transactions with
DMA_TRANS_ABORTED once the context has stopped, from the error log
or from the context status, so that synchronize returns at once?

2. A fault that stops the whole function under load
---------------------------------------------------
What I saw, with four processes migrating THPs between DRAM and CXL
through dcbm from Shivank's offload series [2], 16 channels, and one
copy per run sent to an unmapped IOVA:
- Usually only the faulting context stops, as in 1.
- Sometimes the whole function goes to GSV_ERROR: the admin context
  and all client contexts stop, while software has only rung
  doorbells.
- After that no descriptor completes. Every synchronize waits 10 s,
  every channel release WARNs and fails, and new channels fail to
  start. Unbind and rebind of the function recovers it.
- With one copy in flight per channel, only the faulting context
  stops.
- With Wei's 1-13 [3] applied, the error log reports the function error
  within 2 ms of the fault, and 13/44 prints "function stopped after
  hardware error". The DMA channels still wait out 10 s each.

Question: is a bad address in one descriptor expected to stop the
whole function? Either way, could the provider act on the function
failure that 13/44 detects, so that clients get an error at once
instead of after 10 s per channel?

Thanks,
Ravi

[1] https://lore.kernel.org/all/20261130182942.82006-1-ravis.opensrc@gmail.com/
[2] https://lore.kernel.org/all/20261128224616.66122-1-ravis.opensrc@gmail.com/
[3] https://lore.kernel.org/all/20261119202321.1734355-1-wei.huang2@amd.com/
