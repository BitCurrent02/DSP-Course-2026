# Lab 10 - Low-Light Image Enhancement with a Pretrained SID Model

I tested the pretrained SID model on the example image and my own stairway photo. Each comparison shows the original image on the left, the simulated low-light image with added noise in the middle, and the network output on the right.

## Run 1 - Example image

I used the example image with the original settings: `darkFactor = 0.03` and Gaussian noise variance `0.002`. The output was brighter than the simulated input, but you could not recognize the sign.

![Original example image](<Example_03.png>)

![Example image with the original settings](<Comparrison Example.png>)

## Run 2 - My own image

I changed only the input image to my stairway photo. With the same settings, the simulated image was almost black. The stairs and the person were barely visible in the output.

![Original stairway photo](<images.jpg>)

![Stairway with darkFactor 0.03](<Comparrison Own image darkfactor 0,03.png>)

## Run 3 - Increase the dark factor

I increased `darkFactor` from `0.03` to `0.3` and kept the noise variance at `0.002`. This kept 30% of the original pixel intensity before noise was added. The stairs, railing, and person became visible in the output, but a lot still looked grainy.

![Stairway after increasing the dark factor](<Comparrison Own image darkfactor 0,3.png>)

## Run 4 - Reduce the noise level

I kept `darkFactor = 0.3` and reduced the Gaussian noise variance from `0.002` to `0.0002`. Compared with Run 3, everything looked smoother and the edges of the steps were easier to see.

![Final stairway comparison with reduced noise](<Comparrison Own image darkfactor 0,3 and Gaussion 0,0002.png>)
