Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797956128;
	b=FvN9x8zVA8CNTy5iBnEjeTEe7M4IJs4+rNWgIbmNy8NBExMzMIK/O5uUQMA4h9+w06e8
	 cbHwC50V0z9b+2PDLDAC+UVvZ4VoDUvmA/udZfK4WlhN8zBAlZEtSevTiixLeRv3W9mJ3
	 g0e91fiUG9U2pvVvtHgOfOhHS8b1Qk4gPd+2+ZFG7/LFMvtTVfiG8F6Pcv9Igdylt88R+
	 pekYuKZlUzNpj/Nm0jQbIP1+wK3Ak5hIUnMRwK4cC/QPkoMARBnvAuZ7ojLJqVkOFjuFG
	 f0/XJQpP/MUO1qdgF5SM23oA16d8qP4wLR+XCsNnAWIkiEjcf/0BnegAoEI7JYYU00g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=X0hd///WCpWAwk+/Rt95IZU2u1LhhY1EX6S1Z4EfQ60=;
	b=D/Y6KOtRdrhi/17rBaCHa2u14WPOlPFq6pQ26+nlBSj8K2O8v7PZAgnQM3qL/TqzgyKT
	 nAzvU+AuctSuIhVBDAdNLMs/Hq6dUX5jB1USH7gCQNwauyZ9YPoBDqZ1bIVLWmutqxhpy
	 J9V2cUs4OtgPJgaCl6IIT1b3Fjb0bR0tcAoekVj3kjO1KqjEg1gt/znlEAKo2CPWlXdf0
	 WGupvYnYq7uclYrxQjyA9RBZ4vDzBsqQpMfmFSJfSHwlc7L7WW4HPYh9illz0+Me4A0Xs
	 QN7FqnbM13LiewfMZDGOVJ9WKSp6VgTOWE5PXtfaVsG2M8BW2BXTzWJM2NAu0E42LfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNIktejy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E6E606A337
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 16:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E6E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNIktejy
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681ed7a1f78so867995d50.2
        for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 08:15:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797956126; cv=none;
        d=google.com; s=arc-20260327;
        b=NywOGXQwrVDEbG3zfrxPGNpNtdsIkTMjfoG3BMhV9q5I/PZgP301DbXa3Dg0euZEYP
         /FxLTjJhwZHs2zwQhYRJ6Dazq8bzMr0UbiOotINbaYLs/e6i5PmqGoR9wjlPZ4ZoaHNP
         nNAejMMlhEqRoaWgXtpH25lEuA110EMsfoiCdQNdLIVejL1Yy5rLlbg5OrU8A0Z6Nioz
         dFdPMhYirH/I5kBm2A9meK6YkrLXsU8JG03GeUqge8IWhmKzgKwn+RexXBRpoLTU8IjC
         x/ponVfQfQ0tbwAXLWR7pGb/OwOwSus+ZistIqv7KR8a/JvZsRVSiq7OTYp27TZBNzLr
         5DHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=X0hd///WCpWAwk+/Rt95IZU2u1LhhY1EX6S1Z4EfQ60=;
        fh=Hz+6MHMgpDwTndsd5Faf1z6GEkuXTvvz3zcc8kAklgk=;
        b=NcLUrshdLIKrtXUwQYRbh6YFowIAUJS5QB8wQL76tij66ZuA0STneHo7d4+LjsW9wq
         LFiaEIPn6RQ+wdb3HAhN19DyTQkEuCo1jAgKLkk3OOcfSQW5It76udSZMtUxZQOxD5zo
         2K1/7imZsFfJ/iQuI/gIYv+Ci4Am8TBxHd9rOi/99DWoa64/DWpdJSNy2dBKBekKKljp
         F3UM/vC1PBbEQYBPP0hV8T8P0RAS44VDF/ugidiNpxyAqnVExtG8wWodH/vWbB3ZwN4J
         oh0XkVNZwTWqOehDlW6QtDu0+0Dl4XXC1g4a26EvAxdmw7pGEJV392NrVYgcRYM2qdhY
         /dBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956126; x=1798560926; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X0hd///WCpWAwk+/Rt95IZU2u1LhhY1EX6S1Z4EfQ60=;
        b=FNIktejyHGo9uyaJKZG9phqQv7veD+6L3NANAksKvfmsbtJuXpr+eUjPABz6z/Nc4M
         E5x87OIm2jM/JGuL3J/X2bSv4pMdI0h3VVijxAQ85+Ifu0IPQaidpzOgevfFnRBWmKtJ
         CSgncdmh2jZz+d5a0WXtDr22pE4/oiPny33xFkYNO6aqS2OolP9gGdPk84O2zoI9GKCR
         B5cbDhKsF9V4FExIKuisgV2wBq5oFyt+MuLotE3NPYD/D6UHgtkLT5QWP32sJ8bzHACW
         Kvrvg/MOXK0Dw3x1+RaTDQaY0TNK4hMqYtKHSD45mP/mEOTvSxcZcYKK8O8VTvu8YpDB
         FhYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956126; x=1798560926;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X0hd///WCpWAwk+/Rt95IZU2u1LhhY1EX6S1Z4EfQ60=;
        b=Q/1Zq27Us11vgZ3lbv0+DvrC7M9cuOXmnoUoZ0frE/5mwogHKleoe5XCF8reaF+Qol
         T9QOpRskpi3opnh658wvkUcRO959fgACxGrAEllCk6nO6w2dQire485RaOYtRDOXg9g/
         U9RHeGf86+3fOR1lGfR7U+VTjDDHwRVDn9FtTSEeBi2I52Ho6JscHfAXPmiAPtZ3OR5r
         FrUApAJF6Hnxs2Dqk0Kk7sP/Q/lPDxZGaKXbu3F1ha59+NFXTE2eUBIB/9XrIoux3YYA
         azJSKoY49XL9gHLsyQkEU5N5TCICCxYmcRI7MP6Gj4hr0Pl9CJUjYEyMKVXdaz4WZZwG
         MiJQ==
X-Forwarded-Encrypted: i=1; AL+hErGjzYpej8dzg6eMz23t6mQpVj9wWVn6xiun9aZx/b5nujpwxkyrXtaTudSkIaLMcRyCqAa54Jy3NGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDzcFLX5whsypzmesCGKXfWOGIfnGIXxbiL3daGbiyYO4NyUMk
	yELtE9QiY6BjvzCbRWhHgiBO+JJlrSlAMKQaWG8IdiJUU3/X0URdVsLZ3lptXUbAE2wQmggYrgE
	ov9RpkWreNcE0JDGW5o2EZ38TqjsyIio=
X-Gm-Gg: AZFdTZfEdkfh11MtTBS9SpG8xXBUrHU0BXAnIE0krZtg16r1r56TBYYf86UzYuS/kJ+
	1AilDATR9ZM7/vW48w1iHiQ0lqYAcwvfcjZ45pZdojvgx1Y/dOc9ieH9cYuoD3Mp303okq5ym3V
	7GreloJOjgxjB/oZ08Zhv+z2pNesDTuEkpEHksGnS1/YKueYh9W5h9/Nv3HC7nCx9Qzenb1tZPU
	5cwsrhajbURfGQ27KcGGch65iRlHK9zHmIbJSdp3DrRP74PBdzVmk84szNS97hkuMnNe95+TLBL
	RDXgq02l5g+VxN8DYfQ4pZRWVKeJ36MtqF1F6ABXZuXxOpfgSY5dX+ws3O/7eetHmuXVMaQMaWi
	W4U4Xgi5KhGdpV7rrOqx2xe2NyQwuIEfgHGOlUQAHdzdP89kB9PNDFfEctD/WBA+0E5d8sXDNvf
	KU324=
X-Received: by 2002:a05:690e:1698:b0:67d:e6f2:bcec with SMTP id
 956f58d0204a3-6820ebd7abemr937505d50.103.1797956126527; Tue, 22 Dec 2026
 08:15:26 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Tue, 22 Dec 2026 13:16:32 -0300
X-Gm-Features: Aa3M54q_RFvmnNSwYhoaLeSUuJp0gyI0l11lPSnxPSHjPCSiCHgdv9_U31qeUjI
Message-ID: <CADy8qZhLv0iF16-qLUo45-_uwmt87WEVa9ce35Bd9sYLJDRGdg@mail.gmail.com>
Subject: [PATCH v5] dmaengine: switchtec_dma: check ioremap() return value
To: Kelvin Cao <kelvin.cao@microchip.com>, Logan Gunthorpe <logang@deltatee.com>, 
	Vinod Koul <vkoul@kernel.org>
Cc: Frank.Li@kernel.org, george.ge@microchip.com, 
	Markus Elfring <Markus.Elfring@web.de>, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The initial driver skeleton does not check whether ioremap() returns
NULL. Subsequent accesses to device registers can fault if the
mapping failed.

Return -ENOMEM on mapping failure and reuse the existing memory
cleanup path without attempting to unmap an invalid address.

Fixes: d9587042b50f ("dmaengine: switchtec-dma: Introduce Switchtec
DMA engine skeleton")
Reviewed-by: Logan Gunthorpe <logang@deltatee.com>
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v5:
- Restore the v3 error handling, as requested by Logan Gunthorpe.
- Keep the formatting adjustments from v4.
- Point the Fixes tag to the initial unchecked mapping, as noted by Sashiko.

Compile-tested on x86-64, Linux v7.4-rc4, in v3 before the
formatting-only code change. The exact v5 has not been compile-tested.
The exact v5 create/probe functions also passed 10 mocked control-flow
scenarios; this is not a kernel build or hardware test.
No runtime testing on Switchtec hardware.

 drivers/dma/switchtec_dma.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
index a386c3a..4104c76 100644
--- a/drivers/dma/switchtec_dma.c
+++ b/drivers/dma/switchtec_dma.c
@@ -1262,6 +1262,10 @@ static int switchtec_dma_create(struct pci_dev *pdev)

        swdma_dev->bar = ioremap(pci_resource_start(pdev, 0),
                                 pci_resource_len(pdev, 0));
+       if (!swdma_dev->bar) {
+               rc = -ENOMEM;
+               goto err_free;
+       }

        RCU_INIT_POINTER(swdma_dev->pdev, pdev);

@@ -1339,6 +1343,7 @@ err_exit:
                pci_free_irq(pdev, swdma_dev->chan_status_irq, swdma_dev);

        iounmap(swdma_dev->bar);
+err_free:
        kfree(swdma_dev);
        return rc;
 }
