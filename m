Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598545;
	b=cVF82eoIy4PtEPKz/1EcMX9xfoaq7RqP8Wd3TeyCWxOvLBuMHOrzRq+drWUchAWPGveM
	 k+UPPvojl28GcWForLDRXHVzm+B6lK2Pn9B40JxiofCwsNeMOAPYMqkkC/LOEp7l9qLYB
	 7c6Rtfvw0+qJaHjYJNGcpKQrpi+SDWOOlob05UrRk3RuFiQjZFBBExOi5o+NGTjcfm292
	 dsvILChWyNGwdm2wzYi/Uu74RZ38tJgveH07FBRJ8kUxwTnGuyCgK9+72qcC49QzMX+NP
	 Sbzz98VV/4jr1rNjQJPwfi8GuXr9ctnO5Ar5FpOpywo2oF2c+NYV1hTjbX1cfSV27dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D7qHtn086IJcIUf4MxqE+kC7skoC6wk//MHXX+vB7zk=;
	b=c3yEbnzcitKfu/W8n0yDJeSvRiNtEAVmGdewZ6AHpmvjR43TzSXWBhDA+IDa6ml1t1Kt
	 u1/gJj9Y9/7ZjY8XWfZjg8uOWQI+GtUfbVEqlQlIE5B5l5AERNS56ScNhLd4iLpQiOdFW
	 iD0YvcbD/i/B5Ff1sgDjngA29Lkf6reRP3L/sx0pAMn+JogufteO2qCBdZVIygtLZ5rNe
	 Edt5fRTimTPLngQf6jYNRZw2N1sGnaZyMWfSEh7JReL94HSBFzhAZ4Q2BddZBStCyKbtW
	 v7AV40Zj2CPQAMmojekj6GGQNsj/V9rHv35jSd2rqwN3wOMB/L0hXB13+IOzRZprRyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QZvIRZsN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962EE606A6A2
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 12:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962EE606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QZvIRZsN
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-721a72788bcso716599eaf.1
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 04:55:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797598540; cv=none;
        d=google.com; s=arc-20260327;
        b=hjEDfccs7vWWEMMk6zRyDLTIqvqjx/6MkVr3JvU98Q3Z6KaoW+fudTPRlFSUIolJWf
         eWPWBoaLBPx4LceY+CeemDv3MobBipPD8gaK/I5B2eZPwEafzpC1VFFsJUwlmrgYnpa6
         whl6g6N1ACcer7DVNt5xF1x1tBcW2ycXpMf/mzQzHGRdrjeb6ow2L9Cily/Q33SSKGrK
         VC6xlydUYg3MjnbgkgYkMlwWJT1C6mX1JZjmTk+Xqw7QaysZ7LepeIk0KRbnaXEEf7Xv
         /FkGYn9vlnPwdN1qQpXzYIWt9EBMyGtHvkYiEVsTTBdn08B6aSQPfEU3LGIbLZpya3pv
         K78g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D7qHtn086IJcIUf4MxqE+kC7skoC6wk//MHXX+vB7zk=;
        fh=4gXM5vbeIl36VRL/09dpmJQRXYXAQtsv61reuJm0EvE=;
        b=DEKkGfFjuqAVTqQHPVQgxjJYw/kGk0+nmeqyKnFSj/wepRCRoGXntwxOSdafdy4ORX
         IP3d44FId4WrFKgO1xEDbkmWlBZAUakOX2F3pUlPL00aemckb4ogqYd66TXtW+w4s4/k
         C2/s1Pb83b1Bx7ESFgFYvAbkNhHcfwyzP1Uiz65ax6q9LER0w27HQT4ZD1d2MAlDVPH7
         Y609jnU1QvQYBhxGl4tjGM1ELSohA87R+p6jZ7i0MFRW7WvNQ9E8g2yTKjw9ohgrQ7Jm
         hjQ8HcUW8DflW7Zqi/qzgpHMP/l6IT/aXG7xeL0QUqH6hWrbm+UrpaJx7Xbw1pxjsJjq
         SBIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797598540; x=1798203340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D7qHtn086IJcIUf4MxqE+kC7skoC6wk//MHXX+vB7zk=;
        b=QZvIRZsNu1FMvUOs/N2pKHUIa97DFQ0IASuhA28dlAYlke9UtJsFYfbaAbhRZeDMqT
         /ppqq3yF94jB+8q3VWoJMfzKbelKXePfPWiVjLIKrzwyinD1y1Bc/DpNZqaJDivYzk/Y
         SrEeZJ9EAYMR8HtaFgyI5XJRJV/WJ/1Ta2Yazz0/Tc1nzaKX62hFjUYaDR1mOybB2UDl
         PZQhOQzEOepP/R8x+G7dIAhauwBCBW2QSz48RlOWtMydZy5f7QiD0Be2RJrFiVU1bK4L
         NAq4QmpoCriLe22NUk02IFxa/iXgAZc6862hRuhJp58bcA+QelnkcJZJYvGnGnUeyKfC
         v0dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598540; x=1798203340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7qHtn086IJcIUf4MxqE+kC7skoC6wk//MHXX+vB7zk=;
        b=qjJVEMFm7DmTPs2N8CJq3BpfGJBrYru5l51XjuCfGhM2uMD+8uVp/kE3MmKZkvb+sS
         KO1laTDlHtC+cAIGeJu8QNE0MvCE/0vQy9xTd6QbAk5O8cmLi3oCBOR3u0E9XtWooNI8
         IAKgLhsINlAKYt18cdyklWPUxyEDXH6Gbcn99WmkLW5fhT8a5cbZ5XDw+gujv8pNgdUV
         nS1jlNDYCAs84oM01nXbLckZBZ6x1o1zqPf2ZcCdKkfWFFKn6gx3DUvtCAGTucLl+tTS
         YpQQqgNR5uWqAT4jcfjsZPe0YPyIX2sgMoUZIce8CkBqCcWYkdOkZ+TMb7T8ED0xiUoH
         zdWw==
X-Forwarded-Encrypted: i=1; AL+hErFQJhddjSdFa9UKEe9OFu7lGnZPAjQRFhtzkOME6yvuYKrCKqnZ9oIf1iPDZ2iIBHtBdkQ8SbH3JqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGNUGGvhpa9HBCmoVN4sUgzq+VZgfaWCKWnZBBAutpjgpfV2CN
	7mNVAxEM+Wg+TaiJYSniY/wmLt31mzjRR+cIaAVyFuIdkkme7kQkenrrt+Fo7TR3gL3/8Fe5FVZ
	ovYyVssMQAC226ZCYXymAWttQGBtDU2I=
X-Gm-Gg: AZFdTZeKYFHCRR9WH7V/F0ighH2sgshBXPHR6gKg2qPFewX/qyupkIQcoWQ+CWwBa8O
	sax5B72cSwrm2UUuu2/LRDnPtALIwmx2+ffRkwfanEsTWpJjn3scwYKxRpej5c5sIT6Ocwh8IAQ
	7Ct8K11SzI7YqKvOc4CE8GHRyYrddMcObrHWIcEgplRVH0TBXmB98Miv8p/L1NKNjBe2g2gi13i
	mDXMzrrBzu20WTOaCfi0GY4+s5P5wmCc/zOrbmjK2jJ8wOtGW+5WA4ljhVyX8Su+d61NmYoPgRm
	40tkmzgix1iRq/R/udrSnJzJs5LOetL+grBC/XWMUkjIIPsFf7jfLJ8Wy93w0MZ0fqIdmJL9Gpm
	tb9wi97idI9OBV82sKiszxCYf4WS13BmJ9pwulPpDgimEtZhBXPc1UNwf2KM0veaiirobOYHMNi
	Nr1LNNRbq6dmDQBCspUZtA8Fo=
X-Received: by 2002:a05:6820:558e:b0:71b:e304:1cd5 with SMTP id
 006d021491bc7-725d822d480mr2669624eaf.88.1797598540465; Fri, 18 Dec 2026
 04:55:40 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-dw-axi-dmac-apb-regs-dbg-v1-1-9810e9825856@gmail.com> <ayKCJH1hz6s4WZNJ@ashevche-desk.local>
In-Reply-To: <ayKCJH1hz6s4WZNJ@ashevche-desk.local>
From: Chuanhong Guo <gch981213@gmail.com>
Date: Fri, 18 Dec 2026 20:55:28 +0800
X-Gm-Features: Aa3M54pCXFuhRsUqeTEXgaAObfdBGNY2mDkDw_EGFzFud-Ja4vvjWzK2PjUIBBg
Message-ID: <CAJsYDVLHeW2j=WNJVtvy4Xvg-Sa_JocatTPTs2x3CONcN9-QkQ@mail.gmail.com>
Subject: Re: [PATCH] dmaengine: dw-axi-dmac: use dev_dbg() when apb_regs is absent
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, Vinod Koul <vkoul@kernel.org>, 
	Frank Li <Frank.Li@kernel.org>, Sia Jee Heng <jee.heng.sia@intel.com>, dmaengine@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi!

On Wed, Dec 16, 2026 at 8:20=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Wed, Dec 16, 2026 at 03:12:47PM +0800, Chuanhong Guo wrote:
> > The APB handshake registers (chip->apb_regs) are only present on
> > platforms with AXI_DMA_FLAG_HAS_APB_REGS (currently Intel KeemBay).
> > However, dw_axi_dma_set_hw_channel() is called unconditionally during
> > cyclic/slave transfer preparation and channel termination on all
> > platforms.
> >
> > On platforms without apb_regs (such as Sophgo CV1800B/SG2002 and generi=
c
> > snps,axi-dma-1.01a implementations), this spams the kernel log with
> > "apb_regs not initialized" errors on every peripheral DMA transfer.
> >
> > Downgrade the message to dev_dbg() to match dw_axi_dma_set_byte_halfwor=
d().
>
> This doesn't fix the issue. When ones want to debug something it will bec=
ome
> the even bigger issue (as debugging usually involves more messages from
> different pieces of the kernel). I would drop the message completely.
> If anybody really need this, they should consider dev_vdbg() or even bett=
er
> the trace points.
>
> --
> With Best Regards,
> Andy Shevchenko
>
>

Agreed. I'll send a v2 to drop this.

--=20
Regards,
Chuanhong Guo
