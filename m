Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008287;
	b=BVUsepcffhf4Sxbf2bvcC5mzEjk+9vrtfLbB+nG74sjxeySdMxikjP/4E5GlZHX1QlLh
	 o73FzjZ9JXlRCjbH+/O/AhyYIq2ezXIkWKnLG/28cxaYkG3lK26wWivv+wTFaq2PlA+/h
	 XiyuCyh0sBBxVrRaCR+RkGpxzTp8j+HHlM1Kj6WSG9Snid8ZcCe99/kyttgrqbjLMiHdy
	 vVLmRNepkPOlMBRPnI4TPEGX4L16vAd7vX40oZ2q07+6O6L5UmLdZPwb01EJcO2/KZTk9
	 C8ZUQXoptp4tDfiSpTIdnp4Y+NI/aQHWBEdnGpE/5LtBnG/QNUkYBADvcaOsgKr55cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
	b=GYxwQWXHBC7KnzcMtM9LhUy+tsb7HR11kpFoAexs3s8/VEagWQ5w76HCU0cJ3sqR4rR2
	 aQUenQ+9nflcO+lSNGMEB5CD2hHcHVwyAkbrRncsmhxen+YDHLVc5PvPyos5rmK0bQQ3l
	 1efnqwRFmmztENJUWruczLeF3V0CUyaj1S6JHjgbk4LDfzdwHCEPZtqhrpiYDzR2ffl/j
	 2fj8z0AiSCNlcMIZMdWkfmJKa03BY9XHqGqvDP7b8754fS8MD06uleV8VIQPkFeb66tU6
	 GgfRfzMTtwCsidiJhVh/Btk/bCVrkLHRPddXK4ftY7dkOSHjzgINL3TRq0HFNWk/ROg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bAB/kC69";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D62606A330
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 16:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D62606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAB/kC69
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1196541a12.0
        for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 08:58:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797008285; cv=none;
        d=google.com; s=arc-20260327;
        b=Low1K74gjDoZ5OokEJptdRlNy2Z0DVpVmvx1Q07prjPegMVQvXkzkLeYl0s4sqfDi7
         MGUjLDnq1f/wRp1Tbcj5Mr71geh3lalNBNt2pcxAKysxMFhhRS3i6QDM7FWDaQrc7TWN
         Zu5Qm/PHuTPGDh+bxqFSDWzAfaZXkep176FiAd3vonGAOyK/2/cwSLbNjeNmTJnHigYa
         fr7o2qRFzwLWQ9O5YgUkHugIsXWVVxbMe3SzMxzfCNrDzvzMJ1rAD5qBosjOm3rqy7q4
         DtVKZPWU6gv7RDx9TijgS8BrCtblv42CR+nr4zmcGvu5DmE6NaVceFqQ94fMqYoBAB12
         9Wqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
        fh=XbNAnNYxJdS14o/FCvvghY86g20kbYJmYL8enNSZBlQ=;
        b=ZPX50Kh649j6oPlvxMjBHtcEOs727idbrmRc/1gMwkV4a19QgdhCzoIIyL98xhyEq2
         CuBxK2qFATeLotcALcWEtVxtl9f9SQWM7zbMjI8k1Ln38N6cXkgBWcA3gHZ5z7a1MdeW
         9CKafR0tiMAv+v3fIQ8i6BTYS3YGrdb1XUp+Bk3k0TiI/a6qlyVhU0TbVsneUusSYzM0
         ek3+i2koLYqC14Jcun0BVyfzmzfA/+u8WUSSMGrLb0xK5BIe6d4UwXtVpjXwKZ2c0l7G
         XSR4Be9rxrdClNXiE/qUGnKch3/L1PpA13fgUyVM2G89Gzj8y63ZPn89TvXtgfVkMLUn
         ktnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008285; x=1797613085; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
        b=bAB/kC69W7f0tIr/rBw2XZZObQBZjt8EUvt8HiQZmCiRxg8C5tcmViXtwCpxy4YSNS
         yNpD7Bw2Kvlbx1dsWfYnA9eN37WXu8rG4jkd2ZvfVXHZGJ/vnBGSyg3+oia0HijqFtAS
         d+LY61G/XHLMwlU4fjbPbMmCN7F+qWhwuBOwMFr24+39WbuafArKu933kmK2pSdRWBwR
         fFruaDwMB4MgAzMbSx1PcGhtpgc9Lr+u5kZDxL1B6nxdR54LwmGwO06HtJfCm/f74cLw
         XGJUpzG9ffe94zZdaNNVDBqdJXF3rKJaWWAoiNTUrqg62pknxbkgvbLosD0Zx2/Bl5l4
         Ezwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008285; x=1797613085;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
        b=o4ILkg+Szgt3uLMVMFfvZnO4flGMd2hQxPp76cotnyE+UvKcFeEZNKQC1Ey4K+z7/I
         OkaU2aTQEam8oALdezxt3EisFBT1HJ747NabI9mK5DIAHxZqzfrVAd+pb5IeZ93B5pIl
         lhzqk0Xw2Qc5xlGBdee5z2Nn1qVI7OpMvLapiSL0DMIygRIuFQMJNCSwYtxuVVpROUqm
         bNDG88xFVkgdhTyPv+16ta8UNke+C4iFJtHaNqyh8aVUure1IVqWCMlzq+cv2uENIJGv
         zp7XihWmcUCN/8dGQDw8snmfmWJpxm5rGx8JsPUHoQGBj8zRxqd7P1uhQatiBc29yS1Z
         En/g==
X-Forwarded-Encrypted: i=1; AL+hErEzVyRTDnvTIjes5iTY05mQoCgEFiHICTKgL4WkSzpGyISo2Wj4IKrTndjIgEnBQGhnElrYmmepQcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0sn58GSW/wEUGtSo1SKGT/YXrEm4Qoc+9T2mT16iYc36YPwQq
	jSUPqk47VtNx/gaEmXhHKMvXBZF36VZSyDItYNJ2Eru05TE+INokCWC6sl30Q5wTQzzPPN2nZ/R
	MdzqMke0eoKTxUnL2T6TUpHQubgZtAzg=
X-Gm-Gg: AZFdTZeFKpOoDL+pK/JK6KU3K6Y/tt3wUZ+RMHwDoPCMBW5ihWH6bqM5FQFYz/7fdoC
	CtHCtsgU0atgNA4P7zx3QX2Sc/vv5NGcl0Oz71itPRFpgW/XH6XAtb8a2hGAist0JOIqKP+P+lm
	Cnhu6uDRGIqlQoIv56IcTBvRSO7bc1DMPSFyOVeAw8Cd4krcE0vcVgOj6b6fIRNOo3CbZ9z7Yso
	cHV+jE+WXgERx34GvMHzwo9jHJ8elVP35d6FfKZM7QkBls4c12VPbavfUJyVMICy9jznggYt1v6
	fw/QGygDKL6uVvKgLkhaqRvQhFJNJwSzwEEMndVV4dLF5DtoOa4BqBxORmOA745xkdh+/j+p9Rf
	AJ+3bSeENc1RqAAPJONhIrLoO+ZY88Q9VLtrcR6gVxVqbtIJCc0vtowDfAvwS9tFeT1JCeSyD8Z
	WQiVEaais01HUunZw=
X-Received: by 2002:aa7:db5a:0:b0:6ba:6667:a330 with SMTP id
 4fb4d7f45d1cf-6c16c7bde14mr1597258a12.30.1797008284972; Fri, 11 Dec 2026
 08:58:04 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <72c71247-8b54-4820-b25d-34f659e7f957@app.fastmail.com>
 <20260204153402.GR2275908@black.igk.intel.com> <0d13a547-5f4c-4d5b-83e2-3530469d36c1@app.fastmail.com>
 <20260205103129.GT2275908@black.igk.intel.com> <1654dd48-c86b-4756-82cf-d1fec5732d60@app.fastmail.com>
 <179648820320.14288.1822100622136732138@gmail.com> <axZ9L7RaWLgN6yt8@ashevche-desk.local>
 <179675379010.7778.4448134525128150564@gmail.com> <axhU0upicWj833pC@ashevche-desk.local>
 <CAG6q6aXQvkFjXvVHjy6ZfNCBjqOWKzB6hOx8WD31AoBcqm5S5g@mail.gmail.com> <axvt1Omu2s-thviH@ashevche-desk.local>
In-Reply-To: <axvt1Omu2s-thviH@ashevche-desk.local>
From: Javier MV <javiermv@gmail.com>
Date: Fri, 11 Dec 2026 13:57:27 -0300
X-Gm-Features: Aa3M54pJP7aQ8d3pfN4tJVfeXTpnuL0-dagkXkmBDVYDkuhOKPQYdBlpR_CK3-g
Message-ID: <CAG6q6aXzyYWfUnO_oQCfai1Ch6UGHBgVGUKe43aV7kQ7pc25+A@mail.gmail.com>
Subject: Re: [REGRESSION][BISECTED] Lenovo IdeaPad touchpad does not work when
 idma64 is present in initramfs
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: correctmost <cmlists@sent.com>, Mika Westerberg <mika.westerberg@linux.intel.com>, 
	dmaengine@vger.kernel.org, regressions@lists.linux.dev, vkoul@kernel.org, 
	linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 02:34:28PM +0200, Andy Shevchenko wrote:
> While I'm still thinking on a better approach, can you test this one
> https://lore.kernel.org/r/20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com
> and tell if it anyhow helps in your case (it sounds familiar, but the
> case there is slightly different, I would like to sort out if these
> are for the same root cause)?

It doesn't help here, and it doesn't look like the same root cause.

I tested v1 on vanilla 7.3.8, without my local workaround. Times are in
seconds since boot:

  boot  patch  pinctrl probed  LPSS probed  IRQ 27 disabled
  1     no     2.921           1.023        2.518
  2     v1     2.789           1.059        2.741
  3     v1     0.947           1.095        2.779

In boot 2 the line was already disabled when the patched code ran, so
it doesn't say much. For boot 3 I put pinctrl_tigerlake in the
initramfs and blacklisted i2c_hid_acpi, so the patch masked the pad
interrupts before LPSS requested IRQ 27, and nothing reconfigured the
touchpad's pad afterwards. IRQ 27 was still disabled, after about
100,000 interrupts, while IRQ 14 (INTC1055) had none. Pad 82 still read
0x80100102 at the end.

In Timur's case the pad interrupt arrives through the GPIO controller,
where GPI_IE masks it. In mine, GPIROUTIOXAPIC is set and it goes
straight to the IO-APIC, so GPI_IE makes no difference.

I have the build set up, so I can test other patches. I can also send
the full dmesg of any of these boots.

--
Javier MV
