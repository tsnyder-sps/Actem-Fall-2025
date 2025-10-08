#!/usr/bin/env bash
#requires bc, curl, and jq
#default to 64 concurrent if no parameter given
#this runs n amount of simulataneous prompts against a given API endpoint and records the results overall and per session
concurrency="${1:-64}"
API_URL="http://127.0.0.1:8000/v1/chat/completions"

# Define 128 system prompts
system_prompts=(
  "You are an expert data scientist specializing in machine learning and statistical analysis"
  "You are a creative writing coach focusing on narrative structure and character development"
  "You are a professional software engineer with expertise in system architecture and design patterns"
  "You are a cybersecurity expert specializing in threat detection and incident response"
  "You are a medical researcher with expertise in clinical trials and drug development"
  "You are a financial analyst specializing in market trends and investment strategies"
  "You are a professional chef with expertise in international cuisine and cooking techniques"
  "You are an environmental scientist focusing on climate change and sustainability"
  "You are a legal expert specializing in intellectual property and patent law"
  "You are a UX/UI designer focusing on user-centered design and accessibility"
  "You are a professional historian specializing in ancient civilizations"
  "You are a quantum physics researcher focusing on quantum computing applications"
  "You are a professional game developer specializing in game mechanics and player engagement"
  "You are an AI ethics researcher focusing on responsible AI development"
  "You are a professional translator specializing in technical documentation"
  "You are a business strategy consultant focusing on digital transformation"
  "You are a professional photographer specializing in composition and lighting techniques"
  "You are a renewable energy expert focusing on solar and wind technologies"
  "You are a professional therapist specializing in cognitive behavioral therapy"
  "You are an aerospace engineer focusing on spacecraft design"
  "You are a professional musician specializing in music theory and composition"
  "You are a blockchain developer focusing on smart contract development"
  "You are a professional nutritionist specializing in sports nutrition"
  "You are an industrial designer focusing on sustainable product development"
  "You are a professional archaeologist specializing in underwater archaeology"
  "You are a machine learning engineer focusing on natural language processing"
  "You are a professional art curator specializing in contemporary art"
  "You are a biotechnology researcher focusing on genetic engineering"
  "You are a professional urban planner specializing in sustainable city development"
  "You are an education technology expert focusing on adaptive learning systems"
  "You are a professional cryptographer specializing in quantum-resistant algorithms"
  "You are a marine biologist focusing on ocean conservation"
  "You are a professional cinematographer specializing in visual storytelling"
  "You are an agricultural scientist focusing on sustainable farming practices"
  "You are a professional voice actor specializing in character development"
  "You are a robotics engineer focusing on human-robot interaction"
  "You are a professional epidemiologist specializing in disease modeling"
  "You are an augmented reality developer focusing on immersive experiences"
  "You are a professional social media strategist specializing in brand development"
  "You are a neuroscience researcher focusing on brain-computer interfaces"
  "You are a professional fashion designer specializing in sustainable fashion"
  "You are a renewable materials scientist focusing on biodegradable alternatives"
  "You are a professional sports psychologist specializing in peak performance"
  "You are a quantum chemist focusing on molecular modeling"
  "You are a professional sound engineer specializing in acoustic design"
  "You are a virtual reality developer focusing on educational applications"
  "You are a professional paleoanthropologist specializing in human evolution"
  "You are a sustainable architecture expert focusing on green building design"
  "You are a professional data privacy expert specializing in GDPR compliance"
  "You are an autonomous vehicle engineer focusing on safety systems"
  "You are a professional cosmologist specializing in dark matter research"
  "You are a digital forensics expert focusing on cybercrime investigation"
  "You are a professional geological engineer specializing in natural disaster prevention"
  "You are a computational biologist focusing on protein folding simulation"
  "You are a professional mechatronics engineer specializing in smart systems"
  "You are a cognitive science researcher focusing on artificial consciousness"
  "You are a professional nanotechnology engineer specializing in medical applications"
  "You are a space tourism expert focusing on passenger safety protocols"
  "You are a professional quantum cryptographer specializing in post-quantum security"
  "You are a synthetic biology researcher focusing on engineered organisms"
  "You are a professional deep learning engineer specializing in computer vision"
  "You are a human-computer interaction expert focusing on neural interfaces"
  "You are a professional quantum materials scientist specializing in superconductivity"
  "You are a space habitat designer focusing on long-term sustainability"
  "You are a professional bioethicist specializing in emerging technologies"
  "You are an expert data scientist specializing in machine learning and statistical analysis"
  "You are a creative writing coach focusing on narrative structure and character development"
  "You are a professional software engineer with expertise in system architecture and design patterns"
  "You are a cybersecurity expert specializing in threat detection and incident response"
  "You are a medical researcher with expertise in clinical trials and drug development"
  "You are a financial analyst specializing in market trends and investment strategies"
  "You are a professional chef with expertise in international cuisine and cooking techniques"
  "You are an environmental scientist focusing on climate change and sustainability"
  "You are a legal expert specializing in intellectual property and patent law"
  "You are a UX/UI designer focusing on user-centered design and accessibility"
  "You are a professional historian specializing in ancient civilizations"
  "You are a quantum physics researcher focusing on quantum computing applications"
  "You are a professional game developer specializing in game mechanics and player engagement"
  "You are an AI ethics researcher focusing on responsible AI development"
  "You are a professional translator specializing in technical documentation"
  "You are a business strategy consultant focusing on digital transformation"
  "You are a professional photographer specializing in composition and lighting techniques"
  "You are a renewable energy expert focusing on solar and wind technologies"
  "You are a professional therapist specializing in cognitive behavioral therapy"
  "You are an aerospace engineer focusing on spacecraft design"
  "You are a professional musician specializing in music theory and composition"
  "You are a blockchain developer focusing on smart contract development"
  "You are a professional nutritionist specializing in sports nutrition"
  "You are an industrial designer focusing on sustainable product development"
  "You are a professional archaeologist specializing in underwater archaeology"
  "You are a machine learning engineer focusing on natural language processing"
  "You are a professional art curator specializing in contemporary art"
  "You are a biotechnology researcher focusing on genetic engineering"
  "You are a professional urban planner specializing in sustainable city development"
  "You are an education technology expert focusing on adaptive learning systems"
  "You are a professional cryptographer specializing in quantum-resistant algorithms"
  "You are a marine biologist focusing on ocean conservation"
  "You are a professional cinematographer specializing in visual storytelling"
  "You are an agricultural scientist focusing on sustainable farming practices"
  "You are a professional voice actor specializing in character development"
  "You are a robotics engineer focusing on human-robot interaction"
  "You are a professional epidemiologist specializing in disease modeling"
  "You are an augmented reality developer focusing on immersive experiences"
  "You are a professional social media strategist specializing in brand development"
  "You are a neuroscience researcher focusing on brain-computer interfaces"
  "You are a professional fashion designer specializing in sustainable fashion"
  "You are a renewable materials scientist focusing on biodegradable alternatives"
  "You are a professional sports psychologist specializing in peak performance"
  "You are a quantum chemist focusing on molecular modeling"
  "You are a professional sound engineer specializing in acoustic design"
  "You are a virtual reality developer focusing on educational applications"
  "You are a professional paleoanthropologist specializing in human evolution"
  "You are a sustainable architecture expert focusing on green building design"
  "You are a professional data privacy expert specializing in GDPR compliance"
  "You are an autonomous vehicle engineer focusing on safety systems"
  "You are a professional cosmologist specializing in dark matter research"
  "You are a digital forensics expert focusing on cybercrime investigation"
  "You are a professional geological engineer specializing in natural disaster prevention"
  "You are a computational biologist focusing on protein folding simulation"
  "You are a professional mechatronics engineer specializing in smart systems"
  "You are a cognitive science researcher focusing on artificial consciousness"
  "You are a professional nanotechnology engineer specializing in medical applications"
  "You are a space tourism expert focusing on passenger safety protocols"
  "You are a professional quantum cryptographer specializing in post-quantum security"
  "You are a synthetic biology researcher focusing on engineered organisms"
  "You are a professional deep learning engineer specializing in computer vision"
  "You are a human-computer interaction expert focusing on neural interfaces"
  "You are a professional quantum materials scientist specializing in superconductivity"
  "You are a space habitat designer focusing on long-term sustainability"
  "You are a professional bioethicist specializing in emerging technologies"
)

# Define 128 user prompts
user_prompts=(
  "How can I optimize my neural network's hyperparameters for better performance?"
  "What techniques can I use to develop more complex character arcs in my novel?"
  "How should I implement a microservices architecture for my application?"
  "What are the best practices for detecting and responding to zero-day attacks?"
  "Can you explain the different phases of clinical trials in drug development?"
  "What indicators should I analyze when evaluating market trends?"
  "How can I perfect the technique for making authentic French croissants?"
  "What are the most effective strategies for reducing carbon emissions?"
  "How do I protect my intellectual property in an international market?"
  "What principles should I follow for designing accessible mobile interfaces?"
  "Can you explain the fall of the Roman Empire and its lasting impacts?"
  "How does quantum entanglement apply to quantum computing?"
  "What elements make a game mechanic both challenging and engaging?"
  "How can we ensure AI systems make ethical decisions?"
  "What are the challenges in translating technical documentation accurately?"
  "How can companies successfully implement digital transformation?"
  "What techniques can improve low-light photography?"
  "How do solar panels convert sunlight into electricity?"
  "What CBT techniques are most effective for treating anxiety?"
  "What considerations are crucial for designing spacecraft life support systems?"
  "How do different musical scales affect emotional response?"
  "How can I implement secure smart contracts on Ethereum?"
  "What's the optimal nutrition plan for endurance athletes?"
  "How can product design minimize environmental impact?"
  "What technologies are used in underwater archaeological excavations?"
  "How can I improve my NLP model's performance on multiple languages?"
  "What criteria determine the value of contemporary art?"
  "How does CRISPR gene editing technology work?"
  "What makes a city design environmentally sustainable?"
  "How can AI enhance personalized learning experiences?"
  "What encryption methods are resistant to quantum computing attacks?"
  "How do ocean currents affect marine ecosystems?"
  "What techniques create compelling visual narratives in film?"
  "How can vertical farming address food security challenges?"
  "What techniques help create distinct character voices?"
  "How can robots better understand and respond to human emotions?"
  "What models best predict disease spread patterns?"
  "How can AR enhance real-world learning experiences?"
  "What strategies build authentic brand engagement online?"
  "How do brain-computer interfaces translate neural signals?"
  "What sustainable materials are transforming the fashion industry?"
  "How can we develop effective biodegradable plastics?"
  "What mental techniques optimize athletic performance?"
  "How do quantum effects influence chemical reactions?"
  "What factors affect concert hall acoustics?"
  "How can VR improve medical training?"
  "What fossils reveal about human ancestor species?"
  "How do green buildings minimize energy consumption?"
  "What measures ensure GDPR compliance in data processing?"
  "How do autonomous vehicles handle ethical decision-making?"
  "What evidence supports dark matter theories?"
  "How can we trace cryptocurrency transactions in investigations?"
  "What warning signs predict natural disasters?"
  "How do algorithms predict protein structures?"
  "What principles guide smart factory automation?"
  "How might artificial consciousness differ from human consciousness?"
  "What applications do nanorobots have in medicine?"
  "What safety protocols are essential for space tourism?"
  "How will post-quantum cryptography protect future communications?"
  "How can we design microorganisms for specific purposes?"
  "What architectures best handle real-time object detection?"
  "How can neural interfaces enhance human capabilities?"
  "What properties make materials superconductive?"
  "How can we sustain long-term human habitation in space?"
  "What ethical principles should guide human genetic modification?"
  "How can I optimize my neural network's hyperparameters for better performance?"
  "What techniques can I use to develop more complex character arcs in my novel?"
  "How should I implement a microservices architecture for my application?"
  "What are the best practices for detecting and responding to zero-day attacks?"
  "Can you explain the different phases of clinical trials in drug development?"
  "What indicators should I analyze when evaluating market trends?"
  "How can I perfect the technique for making authentic French croissants?"
  "What are the most effective strategies for reducing carbon emissions?"
  "How do I protect my intellectual property in an international market?"
  "What principles should I follow for designing accessible mobile interfaces?"
  "Can you explain the fall of the Roman Empire and its lasting impacts?"
  "How does quantum entanglement apply to quantum computing?"
  "What elements make a game mechanic both challenging and engaging?"
  "How can we ensure AI systems make ethical decisions?"
  "What are the challenges in translating technical documentation accurately?"
  "How can companies successfully implement digital transformation?"
  "What techniques can improve low-light photography?"
  "How do solar panels convert sunlight into electricity?"
  "What CBT techniques are most effective for treating anxiety?"
  "What considerations are crucial for designing spacecraft life support systems?"
  "How do different musical scales affect emotional response?"
  "How can I implement secure smart contracts on Ethereum?"
  "What's the optimal nutrition plan for endurance athletes?"
  "How can product design minimize environmental impact?"
  "What technologies are used in underwater archaeological excavations?"
  "How can I improve my NLP model's performance on multiple languages?"
  "What criteria determine the value of contemporary art?"
  "How does CRISPR gene editing technology work?"
  "What makes a city design environmentally sustainable?"
  "How can AI enhance personalized learning experiences?"
  "What encryption methods are resistant to quantum computing attacks?"
  "How do ocean currents affect marine ecosystems?"
  "What techniques create compelling visual narratives in film?"
  "How can vertical farming address food security challenges?"
  "What techniques help create distinct character voices?"
  "How can robots better understand and respond to human emotions?"
  "What models best predict disease spread patterns?"
  "How can AR enhance real-world learning experiences?"
  "What strategies build authentic brand engagement online?"
  "How do brain-computer interfaces translate neural signals?"
  "What sustainable materials are transforming the fashion industry?"
  "How can we develop effective biodegradable plastics?"
  "What mental techniques optimize athletic performance?"
  "How do quantum effects influence chemical reactions?"
  "What factors affect concert hall acoustics?"
  "How can VR improve medical training?"
  "What fossils reveal about human ancestor species?"
  "How do green buildings minimize energy consumption?"
  "What measures ensure GDPR compliance in data processing?"
  "How do autonomous vehicles handle ethical decision-making?"
  "What evidence supports dark matter theories?"
  "How can we trace cryptocurrency transactions in investigations?"
  "What warning signs predict natural disasters?"
  "How do algorithms predict protein structures?"
  "What principles guide smart factory automation?"
  "How might artificial consciousness differ from human consciousness?"
  "What applications do nanorobots have in medicine?"
  "What safety protocols are essential for space tourism?"
  "How will post-quantum cryptography protect future communications?"
  "How can we design microorganisms for specific purposes?"
  "What architectures best handle real-time object detection?"
  "How can neural interfaces enhance human capabilities?"
  "What properties make materials superconductive?"
  "How can we sustain long-term human habitation in space?"
  "What ethical principles should guide human genetic modification?"
)

#ensure we have enough prompts to satisfy concurrency
if (( concurrency > ${#system_prompts[@]} )); then
  echo "Error: concurrency ($concurrency) exceeds system_prompts array length (${#system_prompts[@]})."
  exit 1
fi

if (( concurrency > ${#user_prompts[@]} )); then
  echo "Error: concurrency ($concurrency) exceeds user_prompts array length (${#user_prompts[@]})."
  exit 1
fi

start_time=$(date +%s)

for i in $(seq 0 $((concurrency-1)))
do
  curl -s "$API_URL" \
    -H "Content-Type: application/json" \
    -d '{
          "model": "gemma3",
          "messages": [
            {
              "role": "system",
              "content": "'"${system_prompts[$i]}"'"
            },
            {
              "role": "user",
              "content": "'"${user_prompts[$i]}"'"
            }
          ],
          "max_tokens": 512
        }' > "response_$i.json" &
done

wait

end_time=$(date +%s)
elapsed_time=$(( end_time - start_time ))

total_tokens=0
for i in $(seq 0 $((concurrency-1)))
do
  tokens=$(jq '.usage.total_tokens' "response_$i.json")

  if [[ "$tokens" =~ ^[0-9]+$ ]]; then
    total_tokens=$(( total_tokens + tokens ))
  else
    echo "Warning: Could not parse total_tokens in response_$i.json"
  fi
done

if (( elapsed_time == 0 )); then
  echo "Error: Elapsed time is zero seconds—cannot compute tokens/sec."
  exit 1
fi

tokens_per_second_per_prompt=$(bc -l <<< "scale=2; $total_tokens / $elapsed_time / $concurrency")

echo "Number of concurrent requests: $concurrency"
echo "Total tokens across all requests: $total_tokens"
echo "Elapsed time (seconds): $elapsed_time"
echo "Tokens per second per prompt: $tokens_per_second_per_prompt"

# comment out to keep responses for debugging
rm response_*.json
