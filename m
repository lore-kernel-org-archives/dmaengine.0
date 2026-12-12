Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099548;
	b=t0EiUS0P1dkG/XocQ7riQzuZz+klqn+JJIXJk8WESKPBIT8bgbsCft9qV8OmGlkVpJCI
	 HnttHLzBv+/4UMwoJQLCa0exf3T4VmGxe5GXto8/ESYj08IjwBFhNrG6pjB7wqh/R4thN
	 3mduWFQS2keL16IpNZUxqGegX9fX7EV/wKklFjZKJvPfQOLFe5hgmoWvLUrAZlt89ff/r
	 hefpjNBsp4jjVg6Kbun6Dkb2JuWiUJ2aLqd7pUE6rVSaXSbNmDhYhWD8Af1I29Cnb8F0J
	 sQGxBjlzr+p5ywHrcr0H2Vt7uG+qQK/ViRdjTqwsbHBMoqT2JkIxYAg3mklpWNm2w6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FiszeqdvxHzms74aGG+67XnNN1n6G9N/+s6UiSalJKs=;
	b=pcILAl5KBkHulh90zYX0xlHnuNqPpa/0OX9JgIh3DMblwxKsUIpfGZyi2Ro1peHs/c/C
	 +7Zo4lpqpuqj15eGJ14WGHCob2bjlhQa45xarNcLzJU7m0IYjIXn96H4InL7HomVo02ln
	 zD8pL6P03e9L06s42EFvM3KStJ2OvgNf/NGBFjhCilWIK8SrFCeMIn5c4Iu/nwQJYua7N
	 SGpDOYLeuvCHi2DVdXazULP0iXP34FXPypZUlbezKZRl3EDrH/SN77AtXxekiuHz8r/xj
	 0VbU8V0xLawzP/DLAVo6dJCkDnVS/qfA7KhENzCZshydphkWBFCnOZ4X7xv3BKFYIYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Bc/pS093";
	arc=none smtp.remote-ip=74.125.224.129
Received: from mail-yx2-f1.google.com (mail-yx2-f1.google.com [74.125.224.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2594A606A325
	for <dmaengine@vger.kernel.org>; Sat, 12 Dec 2026 18:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2594A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bc/pS093
Received: by mail-yx2-f1.google.com with SMTP id 00721157ae682-8b70fa0f163so5257097b3.0
        for <dmaengine@vger.kernel.org>; Sat, 12 Dec 2026 10:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099547; x=1797704347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FiszeqdvxHzms74aGG+67XnNN1n6G9N/+s6UiSalJKs=;
        b=Bc/pS093XNKALf9kANrUxrnHgtMzn/bxg51QIgVMGZvEM5TITnq9HlzP09wd5zq2z8
         N4E1LctrdOjcZDNGMEgnVCqJUq8WM3GlVPlyaPKCXmGgPBIFEmJSL4WsY4oLO+fSZ5dM
         0x92uORytFAyxniRmQ5srqj6g/Wfk3WPKemoYQmogPZr9yjcvdzDreTJ/U/QzjOPxkzQ
         2p7ToChrPAHxEWuug5ykUgVvWKtlskZn5wvCoKwGrTI5VDZsTS1jmbsbUATtRLTQSXv3
         w33YFla6pMUtJbh09iFE1swNit+Wvlx3pF/xWd8cWK1KnksJk7rRWQyTmAJABTFYWsxe
         yhfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099547; x=1797704347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FiszeqdvxHzms74aGG+67XnNN1n6G9N/+s6UiSalJKs=;
        b=kf/e3VX/Fo+e9AruDjueYob2hTt6n7ll+PXdXAJaC+6Wj2Ps3ajxVBqBlmE3UUwwYj
         A0SppNrGsjUnYkvPvsI/qrEg3IRcTfBS8ildYkwL7TkScA8Bl5Gqv/GllHlkbzrby9VN
         3dxRwznikzfaaekxYLFD0S1+S/9fN97dTd/kb8kXliCkVwz5EuQVioziJ4aN2NxCIXoy
         f2LnZywKwwVg2NpcU6n3a6hP0Eh+d7++WQxIvE2n0A1KyVSIhsqRxyX9mr5J8gFe25fS
         YseykAWNIDnGu4xgfr+smPCBZQgaV5jpHWwdCcMR8QMpwGEDxxAQjho9N97CmQeqrDDD
         drgw==
X-Forwarded-Encrypted: i=1; AL+hErHMNTevLzpO59ebH/YP+kQBpdt1/kEFTtQTryIDgcu+bxXMM5aweNhXpb4RvQIGxQ1e+GBiS64vUhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR8aRy/UfsklcxRtgf5vjAx+PtPkANl8n24iuUrbpZgVhqxNuG
	e7Zmu5V2IdH0vaB0gAj6Xtht4sHCHmUz+aBuFBiGPUeJINXNL5jV31E=
X-Gm-Gg: AZFdTZcO6AtgruPdABUiqdoyrbwEh9TJV6lEXOgOAaxGL4H7ZfH3u0iupHUDV4fsFq6
	phikPyHhN7B7gtd4bymKpcrTh2WnNBWDEHjM6FvRhZa0/bAHqtFJNlnNaDWbnGbTmbHmPMlETRl
	wURPKkQ6/pbqsut+GBMo5dsYTs3b1Ica4vz4AbBswg/0xl/dkxb5hubXqLWvd3QJ7fvlOIi1b5X
	Da2DpR4Ayn/9XXh1nMxn0XCSDNoR5VXG8sgtFKOTLf72CfTLeO9EaViCCAk5DwIfgqmn//LBTX5
	spIFEPs9gpe+80VpPyJth2pz2Un8PmI0+tvaxLph4QZE6bSas2ggDTtvasTzHIAu1TW11VFqlyG
	QkjrbmMeaTFFEWDfXUgoJWlve8ziteyPX32IO9qYp8ptRdG9ea/OCZoGtCvGOTeYTj1UMER9CKP
	L2URQQkyGNbvqfaJUvxXxLsrQ1KhFBbFF8zu+irj+mwllkYL/fzHTOKwK7ayqEWmT2ixfjIuoqw
	iuRHTYzhSKIkDmIbx3JuBsO41+Pgc6jJqJHvwwpt8Q5r4SrLsKn5lSiKGYhZTdlta2wEy4jUhvK
	FQrjUAjmAMxC6gmWTKRcHfOzYLwxIYSGcAT3ABGWnTkSHsmIiwb8zK0ddkWiIG/zgDlrag5wPPU
	O7wu2vc1L5KKJcPI12w==
X-Received: by 2002:a05:690c:39c:b0:8b1:70be:d4d0 with SMTP id 00721157ae682-8b7776789b4mr5723607b3.48.1797099547032;
        Sat, 12 Dec 2026 10:19:07 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:bd09:532a:5dc4:8753])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b813cf8sm3988507b3.17.2026.12.12.10.19.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 10:19:05 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Karim Manaouil <kmanaouil.dev@gmail.com>,
	Shivank Garg <shivankg@amd.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	Nathan Lynch <nathan.lynch@amd.com>,
	dmaengine@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 04/10] drivers/migrate_offload: add DMA batch copy driver (dcbm)
Date: Sat, 12 Dec 2026 10:19:03 -0800
Message-ID: <20261212181903.34551-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209213855.246931-1-daniel1.byrne@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com> <20261201141259.2124188-5-daniel1.byrne@intel.com> <o3xmy4vlnvij5zd7u3vbhnep5eiot3hwvsg5rgk4qxo376oiyc@ri4emqe6o2if> <20261209213855.246931-1-daniel1.byrne@intel.com>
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


On Wed, 9 Dec 2026 13:38:55 -0800, Daniel Byrne wrote:
> I ran some tests for this. The test is move_pages() with one thread
> between two NUMA nodes with DSA, with both 4 KiB folios and 2 MiB
> folios. With copy on the CPU as the baseline I get:
>                                     4 KiB    2 MiB
>   dcbm (in this RFC)                1.0x     7.1x

Hi Daniel,

SDXI counterpart below, similar move_pages() test, on an AMD
EPYC system (v7.4-rc2 + this RFC + Nathan's SDXI v4 [1] +
Shivank's copy_mc v4 [2] -- so the CPU baseline includes copy_mc
v4). Both IOMMU modes; "down" = CXL -> DRAM, "up" = DRAM -> CXL.

Speedup vs CPU (= 1.00x baseline), three-rep medians:

                         |           PT          |         no-PT
                         |  4 KiB    |  2 MiB    |  4 KiB    |  2 MiB
                         |  dn   up  |  dn   up  |  dn   up  |  dn   up
  dcbm,  1 ch            | 0.25 0.32 | 1.83 1.26 | 0.10 0.12 | 1.68 1.18
  dcbm,  4 ch            | 0.29 0.37 | 1.79 1.25 | 0.11 0.13 | 1.69 1.18
  dcbm, 16 ch            | 0.54 0.60 | 1.81 1.25 | 0.14 0.16 | 1.68 1.19
  dcbm, 16 ch, skip=1    | 1.02 1.06 | 1.79 1.25 | 1.02 1.02 | 1.69 1.18

Same qualitative split as DSA, sharper: 4 KiB is a regression at
every channel count without skip_small_only (not a wash), 2-4x
worse without PT (3.8x at 16 ch); 2 MiB is near-flat across
modes. Last row (skip_small_only=1) is explained at the end.

> For a breakdown, I added some timers to see where the time is
> spent for a 4 KiB folio. The copy time is about the same as the
> CPU copy would take, and it is split like this:
>   DMA mapping                         6%
>   prep and submit                    34%
>   asleep, waiting for completions    39%
>   waiting for the last completions    3%
>   unmapping and cleanup              18%

Same four-phase instrumentation on SDXI (folios_copy_dma, 4 KiB,
1 GiB, 1 channel; your wait + wait-last folded into one column):

                     |  map  |  submit |  wait  |  cleanup
  SDXI, PT           |  0.8% |  92.6%  |   6.3% |   0.3%
  SDXI, no-PT        |  1.1% |  35.0%  |   2.4% |  61.8%

> But every folio still gets a descriptor of its own, and the
> prep and submit for each one is about a third of the time.

Sharper on SDXI PT: prep + dmaengine_submit + done_submitting is
~93%, not a third. Per-folio cost ~2.5 us from the same
instrumentation, paid 262144 times per GiB. More channels cut
wall time but barely cut the submit share (~93% at 1 ch, ~87%
at 16 ch).

At 4 KiB no-PT, cleanup dominates; that phase includes a
per-folio IOMMU unmap, but I have not profiled how much is driver
versus IOMMU cost. 4 KiB wall time grows ~2.5x vs PT at 1 ch. At
2 MiB, one descriptor covers 2 MiB so per-descriptor overhead
amortizes and wait dominates. 2 MiB up plateaus near 1.25x PT /
1.18x no-PT across channel counts in the 1-thread test above
(one thread drives all channels, as in your test). Running up to
16 submitting threads on the same 16 channels lifts aggregate
2 MiB-up throughput ~2x in both IOMMU modes, so the plateau is
per-thread work, not a CXL-write-BW or engine ceiling. Timers
are ktime_get_ns around each phase; treat the 4 KiB breakdown as
approximate.

> With the fixes and batch support, my same test gives:
>                                     4 KiB    2 MiB
>   dcbm w/idxd batch support         1.8x     7.5x
>   same + IOMMU in pt mode           2.4x     9.0x

SDXI's DMA_MEMCPY_SG is not in Nathan's v4 [1] yet; the submit
share above suggests it could move the 4 KiB numbers in the same
direction, though an SG implementation may still do substantial
per-segment prep. Not measured.

> I have a series that lets a dmaengine client poll for a
> descriptor [1], so the client could spin for a short time
> before it sleeps. I think that could be a good middle ground
> here. I think it's best to stay with dmaengine to keep it
> generic.

Your poll-descriptor series [3] applies here too, though its
main effect at 2 MiB would likely be per-batch latency rather
than the per-thread plateau above. On 4 KiB the submit cost
swamps what polling can save, until batch submission reduces
submit share.

Agreed on staying with dmaengine. skip_small_only is a
module_param stopgap: folios_copy_dma refuses a batch of all-base
folios so migrate_pages_batch falls back to CPU copy
(IOMMU-independent, refuses before any DMA is set up). All 512
base-only batches refuse in the 4 KiB cases; batches with any THP
pass through unchanged. Not a long-term abstraction; intended to
drop out once DMA_MEMCPY_SG / batch descriptor support lands.

Thanks,
Ravi

[1] https://lore.kernel.org/dmaengine/20261103-sdxi-base-v4-0-3668ccc7aab8@amd.com/
[2] https://lore.kernel.org/linux-mm/20261201-batpagecopy-v4-0-dd82a573e573@amd.com/
[3] https://lore.kernel.org/dmaengine/20261019150632.4026424-1-daniel1.byrne@intel.com/
