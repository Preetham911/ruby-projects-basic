require 'pry-byebug'

def caesar_cipher(plaintext, gap)
  plaintext_arr = plaintext.split("")
  cipher_arr = []
  for letter in plaintext_arr
	ascii_val = letter.ord + gap
	case 
	  when ascii_val.between?(70, 95)
	    ciphertext = (ascii_val - "A".ord) % 26
	    ciphertext += "A".ord
	    cipher_arr.push(ciphertext.chr)
	  when ascii_val.between?(102, 127)
		ciphertext = (ascii_val - "a".ord) % 26
		ciphertext += "a".ord
		cipher_arr.push(ciphertext.chr)
	  else
		ciphertext = ascii_val - gap
		cipher_arr.push(ciphertext.chr)
	end
  end
  c_text = cipher_arr.join("")
  p c_text
  debugger
end

plaintext = "What a program!"
gap = 5
p "It is working!"
caesar_cipher(plaintext, gap)

